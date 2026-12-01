;;;; emissary.asd

(defsystem "emissary"
  :description "Authenticated execution over Nostr: a key that answers requests from
                the principals it serves -- gift-wrapped DMs (NIP-17), Marmot (MLS)
                groups, FIPS -- by an authenticated sender, with a pluggable handler
                (by default each request is evaluated in a fresh, killable modus
                process)."
  :version "0.1.0"
  :author "ynniv"
  :license "MIT"
  :depends-on ("cl-nostr" "bordeaux-threads")
  :serial t
  :components ((:module "src"
                :serial t
                :components ((:file "package")
                             (:file "util")
                             (:file "sandbox")
                             (:file "emissary")
                             (:file "dm")
                             (:file "marmot")
                             (:file "fips"))))
  :in-order-to ((test-op (test-op "emissary/test"))))

;;; The offline tests: chunking, principals, dispatch (and the sandbox, with MODUS_BIN).
;;; The end-to-end runs need a relay and modus: test/run-*.sh, by hand.
(defsystem "emissary/test"
  :depends-on ("emissary")
  :components ((:module "test" :components ((:file "unit"))))
  ;; RUN signals an error on a failure: test-op ignores what PERFORM returns.
  :perform (test-op (o c) (uiop:symbol-call :emissary.test :run)))
