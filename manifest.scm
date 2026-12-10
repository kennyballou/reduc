(define-module (manifest)
  #:use-module (guix profiles)
  #:use-module (gnu packages commencement)
  #:use-module (gnu packages ocaml)
  #:export (%project-manifest))

(define %project-manifest
  (packages->manifest
   (list dune
         gcc-toolchain
         opam)))

%project-manifest
