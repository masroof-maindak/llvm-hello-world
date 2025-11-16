# LLVM Hello World

This repository serves as a basic primer to writing and using LLVM passes.

## Usage

```bash
make math.ll
make print-fn-name-pass.so
make run-with-pass
```

## Pre-requisites

- LLVM libraries
- Clang

#### Arch Linux

```
sudo pacman -S llvm clang
```

## Acknowledgements

- [Writing an LLVM Pass](https://llvm.org/docs/WritingAnLLVMNewPMPass.html)
- [Using the New Pass Manager](https://llvm.org/docs/NewPassManager.html)
- [Curiously Recurring Template Pattern](https://stackoverflow.com/questions/4173254/what-is-the-curiously-recurring-template-pattern-crtp)
- [The weak function attribute](https://www.ibm.com/docs/en/i/7.6.0?topic=attributes-weak-function-attribute)
