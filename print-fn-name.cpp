#include <llvm/IR/PassManager.h>
#include <llvm/Passes/PassBuilder.h>
#include <llvm/Passes/PassPlugin.h>

using namespace llvm;

struct PrintFnNamePass : PassInfoMixin<PrintFnNamePass> {
    PreservedAnalyses run(Function &F, FunctionAnalysisManager &) {
        errs() << "Hello: " << F.getName() << "\n";
        return PreservedAnalyses::all();
    }
};

PassPluginLibraryInfo getPrintFnNamePassPluginInfo() {
    return {LLVM_PLUGIN_API_VERSION, "print-fn-name-pass", LLVM_VERSION_STRING, [](PassBuilder &pb) {
                pb.registerPipelineParsingCallback(
                    [](StringRef name, FunctionPassManager &fpm, ArrayRef<PassBuilder::PipelineElement>) {
                        if (name == "print-fn-name-pass") {
                            fpm.addPass(PrintFnNamePass());
                            return true;
                        }

                        return false;
                    });
            }};
}

extern "C" LLVM_ATTRIBUTE_WEAK PassPluginLibraryInfo llvmGetPassPluginInfo() { return getPrintFnNamePassPluginInfo(); }
