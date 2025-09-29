#include "llvm/IR/Function.h"
#include "llvm/IR/Module.h"
#include "llvm/Analysis/FunctionCalls.h"

using namespace llvm;

PreservedAnalyses FunctionCallsPrinterPass::run(Module &M,
                                       ModuleAnalysisManager &AM) {
  for (Function &F : M) {
    if (!F.isDeclaration()) {
      errs() << "Function: " << F.getName() << "\n";
    }
	else {
	  errs() << "Function: " << F.getName() << " (not defined inside current translation unit)\n";
    }
  }
  return PreservedAnalyses::all();
}