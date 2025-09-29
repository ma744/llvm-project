; RUN: opt -disable-output -passes=print-function-calls %s 2>&1 | FileCheck %s

%class.Printer = type { ptr }

@.str = private unnamed_addr constant [12 x i8] c"Hello, %s!\0A\00", align 1
@.str.1 = private unnamed_addr constant [31 x i8] c"This is a direct printf call.\0A\00", align 1

; CHECK-NEXT: addNumbers
; Function Attrs: mustprogress noinline nounwind optnone sspstrong uwtable
define dso_local noundef i32 @addNumbers(i32 noundef %a, i32 noundef %b) #0 align 2 {
entry:
  %a.addr = alloca i32, align 4
  %b.addr = alloca i32, align 4
  store i32 %a, ptr %a.addr, align 4
  store i32 %b, ptr %b.addr, align 4
  %0 = load i32, ptr %a.addr, align 4
  %1 = load i32, ptr %b.addr, align 4
  %add = add nsw i32 %0, %1
  ret i32 %add
}

; CHECK-NEXT: multiplyNumbers
; Function Attrs: mustprogress noinline optnone sspstrong uwtable
define dso_local noundef i32 @multiplyNumbers(i32 noundef %a, i32 noundef %b) #1 {
entry:
  %a.addr = alloca i32, align 4
  %b.addr = alloca i32, align 4
  store i32 %a, ptr %a.addr, align 4
  store i32 %b, ptr %b.addr, align 4
  %0 = load i32, ptr %a.addr, align 4
  %1 = load i32, ptr %b.addr, align 4
  %mul = mul nsw i32 %0, %1
  %call = call noundef i32 @staticMagic(i32 noundef %mul) #4
  ret i32 %call
}

; CHECK-NEXT: staticMagic
; Function Attrs: mustprogress noinline nounwind optnone sspstrong uwtable
define internal noundef i32 @staticMagic(i32 noundef %x) #0 {
entry:
  %x.addr = alloca i32, align 4
  store i32 %x, ptr %x.addr, align 4
  %0 = load i32, ptr %x.addr, align 4
  %add = add nsw i32 %0, 1
  ret i32 %add
}

; CHECK-NEXT: hello
; Function Attrs: mustprogress noinline optnone sspstrong uwtable
define dso_local void @Printer_hello(ptr noundef nonnull align 8 dereferenceable(8) %this) #1 align 2 {
entry:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %this1 = load ptr, ptr %this.addr, align 8
  %name = getelementptr inbounds nuw %class.Printer, ptr %this1, i32 0, i32 0
  %0 = load ptr, ptr %name, align 8
  %call = call i32 (ptr, ...) @printf(ptr noundef @.str, ptr noundef %0) #4
  ret void
}

; CHECK-NEXT: printf (not defined inside current translation unit)
declare i32 @printf(ptr noundef, ...) #2

; CHECK-NEXT: doNothingButReturn
; Function Attrs: mustprogress noinline nounwind optnone sspstrong uwtable
define dso_local void @doNothingButReturn() #0 {
entry:
  ret void
}

; CHECK-NEXT: callPrintf
; Function Attrs: mustprogress noinline optnone sspstrong uwtable
define dso_local void @callPrintf() #1 {
entry:
  %call = call i32 (ptr, ...) @printf(ptr noundef @.str.1) #4
  ret void
}

; CHECK-NEXT: main
; Function Attrs: mustprogress noinline norecurse optnone sspstrong uwtable
define dso_local noundef i32 @main() #3 {
entry:
  %retval = alloca i32, align 4
  store i32 0, ptr %retval, align 4
  call void @declarationOnly() #4
  ret i32 0
}

; CHECK-NEXT: declarationOnly (not defined inside current translation unit)
declare void @declarationOnly() #2

attributes #0 = { mustprogress noinline nounwind optnone sspstrong uwtable "frame-pointer"="all" "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #1 = { mustprogress noinline optnone sspstrong uwtable "frame-pointer"="all" "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #2 = { "frame-pointer"="all" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #3 = { mustprogress noinline norecurse optnone sspstrong uwtable "frame-pointer"="all" "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #4 = { nobuiltin "no-builtins" }

!llvm.module.flags = !{!0, !1, !2, !3, !4}
!llvm.ident = !{!5}

!0 = !{i32 1, !"wchar_size", i32 4}
!1 = !{i32 8, !"PIC Level", i32 2}
!2 = !{i32 7, !"PIE Level", i32 2}
!3 = !{i32 7, !"uwtable", i32 2}
!4 = !{i32 7, !"frame-pointer", i32 2}
!5 = !{!"clang version 20.1.8"}
