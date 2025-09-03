;;; Package --- Summary
;;; Commentary:
;;; It sets cmake-ide variables

;;; Code:
(let-alist projects
  (if (eq .llama.cpp 't)
      (progn (message "llama.cpp already loaded"))
    (progn
      (setq projects '((llama.cpp . 't)))
      (setq CMakeProject "llama.cpp")

      (setq cmake-ide-build-dir
            (concat ide-project-dir
                    "/build/"))
      (setq cmake-ide-build-pool-dir cmake-ide-build-dir)
      (make-directory cmake-ide-build-dir t)
      (setq cmake-ide-cmake-args
            (concat "-D_DEBUG=1 -DCMAKE_BUILD_TYPE=Debug "
	                 "-DCMAKE_EXPORT_COMPILE_COMMANDS=1 "
                    "-DBUILD_TESTING=1"))
      (setq MakeThreadCount 6)
      (setq DebugTarget "llama-cli")
      (setq TargetArguments "")
      (message "llama.cpp emacs project loaded."))))

(provide 'llama.cpp)
;;; emacs.el ends here
