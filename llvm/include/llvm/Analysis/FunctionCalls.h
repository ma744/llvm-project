#ifndef LLVM_PROJECT_PRINTFUNCTIONCALLS_H
#define LLVM_PROJECT_PRINTFUNCTIONCALLS_H

#include "llvm/IR/PassManager.h"

namespace llvm {

class FunctionCallsPrinterPass : public PassInfoMixin<FunctionCallsPrinterPass> {


public:
  PreservedAnalyses run(Module &M, ModuleAnalysisManager &AM);
};

} // namespace llvm

#endif // LLVM_PROJECT_PRINTFUNCTIONCALLS_H
