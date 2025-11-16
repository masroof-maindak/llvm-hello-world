C_SRC := math.c
LL_FILE := math.ll

SRC := print-fn-name.cpp
PASS_SO := print-fn-name-pass.so
PASS_NAME := print-fn-name-pass

$(LL_FILE): $(C_SRC)
	clang -O1 -S -emit-llvm $(C_SRC) -o $(LL_FILE)

$(PASS_SO): $(LL_FILE) $(SRC)
	clang++ -fPIC -shared $(SRC) -o $(PASS_SO) \
		`llvm-config --cxxflags` \
		`llvm-config --ldflags --system-libs --libs core passes`


run-with-pass: $(PASS_SO) $(LL_FILE)
	@# You need to uncomment the line below in case you compile w/ -O0. The
	@# reason being that -O0 compilations will introduce an 'optnone' attribute
	@# that simply prevents passes from being run otherwise

	@# opt -passes=forceattrs -force-remove-attribute=optnone $(LL_FILE) -o $(LL_FILE)

	opt -load-pass-plugin ./$(PASS_SO) -passes=$(PASS_NAME) $(LL_FILE) -disable-output

clean:
	rm -f $(PASS_SO) $(LL_FILE) $(LL_FILE_NO_OPTNONE)

