; ModuleID = 'test1.cpp'
source_filename = "test1.cpp"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-linux-gnu"

@.str = private unnamed_addr constant [31 x i8] c"This is a direct printf call.\0A\00", align 1, !dbg !0
@.str.1 = private unnamed_addr constant [26 x i8] c"Result of addNumbers: %d\0A\00", align 1, !dbg !8

; Function Attrs: mustprogress noinline nounwind optnone sspstrong uwtable
define dso_local noundef i32 @_Z10addNumbersii(i32 noundef %0, i32 noundef %1) #0 !dbg !219 {
  %3 = alloca i32, align 4
  %4 = alloca i32, align 4
  store i32 %0, ptr %3, align 4
    #dbg_declare(ptr %3, !223, !DIExpression(), !224)
  store i32 %1, ptr %4, align 4
    #dbg_declare(ptr %4, !225, !DIExpression(), !226)
  %5 = load i32, ptr %3, align 4, !dbg !227
  %6 = load i32, ptr %4, align 4, !dbg !228
  %7 = add nsw i32 %5, %6, !dbg !229
  ret i32 %7, !dbg !230
}

; Function Attrs: mustprogress noinline nounwind optnone sspstrong uwtable
define dso_local void @_Z12printMessagev() #0 !dbg !231 {
  ret void, !dbg !234
}

; Function Attrs: mustprogress noinline optnone sspstrong uwtable
define dso_local void @_Z10callPrintfv() #1 !dbg !235 {
  %1 = call i32 (ptr, ...) @printf(ptr noundef @.str), !dbg !236
  ret void, !dbg !237
}

declare i32 @printf(ptr noundef, ...) #2

; Function Attrs: mustprogress noinline norecurse optnone sspstrong uwtable
define dso_local noundef i32 @main() #3 !dbg !238 {
  %1 = alloca i32, align 4
  %2 = alloca i32, align 4
  store i32 0, ptr %1, align 4
    #dbg_declare(ptr %2, !239, !DIExpression(), !241)
  %3 = call noundef i32 @_Z10addNumbersii(i32 noundef 3, i32 noundef 4), !dbg !242
  store i32 %3, ptr %2, align 4, !dbg !241
  %4 = load i32, ptr %2, align 4, !dbg !243
  %5 = call i32 (ptr, ...) @printf(ptr noundef @.str.1, i32 noundef %4), !dbg !244
  call void @_Z12printMessagev(), !dbg !245
  call void @_Z10callPrintfv(), !dbg !246
  ret i32 0, !dbg !247
}

attributes #0 = { mustprogress noinline nounwind optnone sspstrong uwtable "frame-pointer"="all" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #1 = { mustprogress noinline optnone sspstrong uwtable "frame-pointer"="all" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #2 = { "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #3 = { mustprogress noinline norecurse optnone sspstrong uwtable "frame-pointer"="all" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }

!llvm.dbg.cu = !{!13}
!llvm.module.flags = !{!211, !212, !213, !214, !215, !216, !217}
!llvm.ident = !{!218}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(scope: null, file: !2, line: 12, type: !3, isLocal: true, isDefinition: true)
!2 = !DIFile(filename: "test1.cpp", directory: "/home/solu/Workspaces/llvm-pass", checksumkind: CSK_MD5, checksum: "fff16f8cd193c71a932425a310bb10cd")
!3 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 248, elements: !6)
!4 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !5)
!5 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!6 = !{!7}
!7 = !DISubrange(count: 31)
!8 = !DIGlobalVariableExpression(var: !9, expr: !DIExpression())
!9 = distinct !DIGlobalVariable(scope: null, file: !2, line: 17, type: !10, isLocal: true, isDefinition: true)
!10 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 208, elements: !11)
!11 = !{!12}
!12 = !DISubrange(count: 26)
!13 = distinct !DICompileUnit(language: DW_LANG_C_plus_plus_14, file: !2, producer: "clang version 20.1.8", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, globals: !14, imports: !15, splitDebugInlining: false, nameTableKind: None)
!14 = !{!0, !8}
!15 = !{!16, !23, !29, !34, !39, !41, !43, !45, !47, !54, !60, !66, !70, !74, !78, !87, !91, !93, !98, !104, !108, !115, !117, !121, !125, !129, !131, !135, !139, !141, !145, !147, !149, !153, !157, !161, !165, !169, !173, !175, !181, !185, !189, !194, !196, !198, !202, !206, !207, !208, !209, !210}
!16 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !17, entity: !18, file: !22, line: 100)
!17 = !DINamespace(name: "std", scope: null)
!18 = !DIDerivedType(tag: DW_TAG_typedef, name: "FILE", file: !19, line: 7, baseType: !20)
!19 = !DIFile(filename: "/usr/include/bits/types/FILE.h", directory: "", checksumkind: CSK_MD5, checksum: "571f9fb6223c42439075fdde11a0de5d")
!20 = !DICompositeType(tag: DW_TAG_structure_type, name: "_IO_FILE", file: !21, line: 51, size: 1728, flags: DIFlagFwdDecl, identifier: "_ZTS8_IO_FILE")
!21 = !DIFile(filename: "/usr/include/bits/types/struct_FILE.h", directory: "", checksumkind: CSK_MD5, checksum: "d20afd864d3b94b5c811d3345d9317bb")
!22 = !DIFile(filename: "/usr/bin/../lib64/gcc/x86_64-pc-linux-gnu/15.2.1/../../../../include/c++/15.2.1/cstdio", directory: "", checksumkind: CSK_MD5, checksum: "140e9118c682fc556b5a634d4d0e0a02")
!23 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !17, entity: !24, file: !22, line: 101)
!24 = !DIDerivedType(tag: DW_TAG_typedef, name: "fpos_t", file: !25, line: 85, baseType: !26)
!25 = !DIFile(filename: "/usr/include/stdio.h", directory: "", checksumkind: CSK_MD5, checksum: "2b86e735d437d54be7e36ccbb6a06d84")
!26 = !DIDerivedType(tag: DW_TAG_typedef, name: "__fpos_t", file: !27, line: 14, baseType: !28)
!27 = !DIFile(filename: "/usr/include/bits/types/__fpos_t.h", directory: "", checksumkind: CSK_MD5, checksum: "32de8bdaf3551a6c0a9394f9af4389ce")
!28 = !DICompositeType(tag: DW_TAG_structure_type, name: "_G_fpos_t", file: !27, line: 10, size: 128, flags: DIFlagFwdDecl, identifier: "_ZTS9_G_fpos_t")
!29 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !17, entity: !30, file: !22, line: 103)
!30 = !DISubprogram(name: "clearerr", scope: !25, file: !25, line: 850, type: !31, flags: DIFlagPrototyped, spFlags: 0)
!31 = !DISubroutineType(types: !32)
!32 = !{null, !33}
!33 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !18, size: 64)
!34 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !17, entity: !35, file: !22, line: 104)
!35 = !DISubprogram(name: "fclose", scope: !25, file: !25, line: 187, type: !36, flags: DIFlagPrototyped, spFlags: 0)
!36 = !DISubroutineType(types: !37)
!37 = !{!38, !33}
!38 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!39 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !17, entity: !40, file: !22, line: 105)
!40 = !DISubprogram(name: "feof", scope: !25, file: !25, line: 852, type: !36, flags: DIFlagPrototyped, spFlags: 0)
!41 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !17, entity: !42, file: !22, line: 106)
!42 = !DISubprogram(name: "ferror", scope: !25, file: !25, line: 854, type: !36, flags: DIFlagPrototyped, spFlags: 0)
!43 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !17, entity: !44, file: !22, line: 107)
!44 = !DISubprogram(name: "fflush", scope: !25, file: !25, line: 239, type: !36, flags: DIFlagPrototyped, spFlags: 0)
!45 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !17, entity: !46, file: !22, line: 108)
!46 = !DISubprogram(name: "fgetc", scope: !25, file: !25, line: 578, type: !36, flags: DIFlagPrototyped, spFlags: 0)
!47 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !17, entity: !48, file: !22, line: 109)
!48 = !DISubprogram(name: "fgetpos", scope: !25, file: !25, line: 819, type: !49, flags: DIFlagPrototyped, spFlags: 0)
!49 = !DISubroutineType(types: !50)
!50 = !{!38, !51, !52}
!51 = !DIDerivedType(tag: DW_TAG_restrict_type, baseType: !33)
!52 = !DIDerivedType(tag: DW_TAG_restrict_type, baseType: !53)
!53 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !24, size: 64)
!54 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !17, entity: !55, file: !22, line: 110)
!55 = !DISubprogram(name: "fgets", scope: !25, file: !25, line: 654, type: !56, flags: DIFlagPrototyped, spFlags: 0)
!56 = !DISubroutineType(types: !57)
!57 = !{!58, !59, !38, !51}
!58 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !5, size: 64)
!59 = !DIDerivedType(tag: DW_TAG_restrict_type, baseType: !58)
!60 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !17, entity: !61, file: !22, line: 111)
!61 = !DISubprogram(name: "fopen", scope: !25, file: !25, line: 267, type: !62, flags: DIFlagPrototyped, spFlags: 0)
!62 = !DISubroutineType(types: !63)
!63 = !{!33, !64, !64}
!64 = !DIDerivedType(tag: DW_TAG_restrict_type, baseType: !65)
!65 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4, size: 64)
!66 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !17, entity: !67, file: !22, line: 112)
!67 = !DISubprogram(name: "fprintf", scope: !25, file: !25, line: 360, type: !68, flags: DIFlagPrototyped, spFlags: 0)
!68 = !DISubroutineType(types: !69)
!69 = !{!38, !51, !64, null}
!70 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !17, entity: !71, file: !22, line: 113)
!71 = !DISubprogram(name: "fputc", scope: !25, file: !25, line: 611, type: !72, flags: DIFlagPrototyped, spFlags: 0)
!72 = !DISubroutineType(types: !73)
!73 = !{!38, !38, !33}
!74 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !17, entity: !75, file: !22, line: 114)
!75 = !DISubprogram(name: "fputs", scope: !25, file: !25, line: 707, type: !76, flags: DIFlagPrototyped, spFlags: 0)
!76 = !DISubroutineType(types: !77)
!77 = !{!38, !64, !51}
!78 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !17, entity: !79, file: !22, line: 115)
!79 = !DISubprogram(name: "fread", scope: !25, file: !25, line: 728, type: !80, flags: DIFlagPrototyped, spFlags: 0)
!80 = !DISubroutineType(types: !81)
!81 = !{!82, !85, !82, !82, !51}
!82 = !DIDerivedType(tag: DW_TAG_typedef, name: "size_t", file: !83, line: 18, baseType: !84)
!83 = !DIFile(filename: "/usr/lib/clang/20/include/__stddef_size_t.h", directory: "", checksumkind: CSK_MD5, checksum: "2c44e821a2b1951cde2eb0fb2e656867")
!84 = !DIBasicType(name: "unsigned long", size: 64, encoding: DW_ATE_unsigned)
!85 = !DIDerivedType(tag: DW_TAG_restrict_type, baseType: !86)
!86 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)
!87 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !17, entity: !88, file: !22, line: 116)
!88 = !DISubprogram(name: "freopen", scope: !25, file: !25, line: 274, type: !89, flags: DIFlagPrototyped, spFlags: 0)
!89 = !DISubroutineType(types: !90)
!90 = !{!33, !64, !64, !51}
!91 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !17, entity: !92, file: !22, line: 117)
!92 = !DISubprogram(name: "fscanf", linkageName: "__isoc23_fscanf", scope: !25, file: !25, line: 445, type: !68, flags: DIFlagPrototyped, spFlags: 0)
!93 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !17, entity: !94, file: !22, line: 118)
!94 = !DISubprogram(name: "fseek", scope: !25, file: !25, line: 769, type: !95, flags: DIFlagPrototyped, spFlags: 0)
!95 = !DISubroutineType(types: !96)
!96 = !{!38, !33, !97, !38}
!97 = !DIBasicType(name: "long", size: 64, encoding: DW_ATE_signed)
!98 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !17, entity: !99, file: !22, line: 119)
!99 = !DISubprogram(name: "fsetpos", scope: !25, file: !25, line: 825, type: !100, flags: DIFlagPrototyped, spFlags: 0)
!100 = !DISubroutineType(types: !101)
!101 = !{!38, !33, !102}
!102 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !103, size: 64)
!103 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !24)
!104 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !17, entity: !105, file: !22, line: 120)
!105 = !DISubprogram(name: "ftell", scope: !25, file: !25, line: 775, type: !106, flags: DIFlagPrototyped, spFlags: 0)
!106 = !DISubroutineType(types: !107)
!107 = !{!97, !33}
!108 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !17, entity: !109, file: !22, line: 121)
!109 = !DISubprogram(name: "fwrite", scope: !25, file: !25, line: 735, type: !110, flags: DIFlagPrototyped, spFlags: 0)
!110 = !DISubroutineType(types: !111)
!111 = !{!82, !112, !82, !82, !51}
!112 = !DIDerivedType(tag: DW_TAG_restrict_type, baseType: !113)
!113 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !114, size: 64)
!114 = !DIDerivedType(tag: DW_TAG_const_type, baseType: null)
!115 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !17, entity: !116, file: !22, line: 122)
!116 = !DISubprogram(name: "getc", scope: !25, file: !25, line: 579, type: !36, flags: DIFlagPrototyped, spFlags: 0)
!117 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !17, entity: !118, file: !22, line: 123)
!118 = !DISubprogram(name: "getchar", scope: !25, file: !25, line: 585, type: !119, flags: DIFlagPrototyped, spFlags: 0)
!119 = !DISubroutineType(types: !120)
!120 = !{!38}
!121 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !17, entity: !122, file: !22, line: 128)
!122 = !DISubprogram(name: "perror", scope: !25, file: !25, line: 868, type: !123, flags: DIFlagPrototyped, spFlags: 0)
!123 = !DISubroutineType(types: !124)
!124 = !{null, !65}
!125 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !17, entity: !126, file: !22, line: 129)
!126 = !DISubprogram(name: "printf", scope: !25, file: !25, line: 366, type: !127, flags: DIFlagPrototyped, spFlags: 0)
!127 = !DISubroutineType(types: !128)
!128 = !{!38, !64, null}
!129 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !17, entity: !130, file: !22, line: 130)
!130 = !DISubprogram(name: "putc", scope: !25, file: !25, line: 612, type: !72, flags: DIFlagPrototyped, spFlags: 0)
!131 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !17, entity: !132, file: !22, line: 131)
!132 = !DISubprogram(name: "putchar", scope: !25, file: !25, line: 618, type: !133, flags: DIFlagPrototyped, spFlags: 0)
!133 = !DISubroutineType(types: !134)
!134 = !{!38, !38}
!135 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !17, entity: !136, file: !22, line: 132)
!136 = !DISubprogram(name: "puts", scope: !25, file: !25, line: 714, type: !137, flags: DIFlagPrototyped, spFlags: 0)
!137 = !DISubroutineType(types: !138)
!138 = !{!38, !65}
!139 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !17, entity: !140, file: !22, line: 133)
!140 = !DISubprogram(name: "remove", scope: !25, file: !25, line: 158, type: !137, flags: DIFlagPrototyped, spFlags: 0)
!141 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !17, entity: !142, file: !22, line: 134)
!142 = !DISubprogram(name: "rename", scope: !25, file: !25, line: 160, type: !143, flags: DIFlagPrototyped, spFlags: 0)
!143 = !DISubroutineType(types: !144)
!144 = !{!38, !65, !65}
!145 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !17, entity: !146, file: !22, line: 135)
!146 = !DISubprogram(name: "rewind", scope: !25, file: !25, line: 780, type: !31, flags: DIFlagPrototyped, spFlags: 0)
!147 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !17, entity: !148, file: !22, line: 136)
!148 = !DISubprogram(name: "scanf", linkageName: "__isoc23_scanf", scope: !25, file: !25, line: 448, type: !127, flags: DIFlagPrototyped, spFlags: 0)
!149 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !17, entity: !150, file: !22, line: 137)
!150 = !DISubprogram(name: "setbuf", scope: !25, file: !25, line: 337, type: !151, flags: DIFlagPrototyped, spFlags: 0)
!151 = !DISubroutineType(types: !152)
!152 = !{null, !51, !59}
!153 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !17, entity: !154, file: !22, line: 138)
!154 = !DISubprogram(name: "setvbuf", scope: !25, file: !25, line: 342, type: !155, flags: DIFlagPrototyped, spFlags: 0)
!155 = !DISubroutineType(types: !156)
!156 = !{!38, !51, !59, !38, !82}
!157 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !17, entity: !158, file: !22, line: 139)
!158 = !DISubprogram(name: "sprintf", scope: !25, file: !25, line: 368, type: !159, flags: DIFlagPrototyped, spFlags: 0)
!159 = !DISubroutineType(types: !160)
!160 = !{!38, !59, !64, null}
!161 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !17, entity: !162, file: !22, line: 140)
!162 = !DISubprogram(name: "sscanf", linkageName: "__isoc23_sscanf", scope: !25, file: !25, line: 450, type: !163, flags: DIFlagPrototyped, spFlags: 0)
!163 = !DISubroutineType(types: !164)
!164 = !{!38, !64, !64, null}
!165 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !17, entity: !166, file: !22, line: 141)
!166 = !DISubprogram(name: "tmpfile", scope: !25, file: !25, line: 197, type: !167, flags: DIFlagPrototyped, spFlags: 0)
!167 = !DISubroutineType(types: !168)
!168 = !{!33}
!169 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !17, entity: !170, file: !22, line: 143)
!170 = !DISubprogram(name: "tmpnam", scope: !25, file: !25, line: 214, type: !171, flags: DIFlagPrototyped, spFlags: 0)
!171 = !DISubroutineType(types: !172)
!172 = !{!58, !58}
!173 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !17, entity: !174, file: !22, line: 145)
!174 = !DISubprogram(name: "ungetc", scope: !25, file: !25, line: 721, type: !72, flags: DIFlagPrototyped, spFlags: 0)
!175 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !17, entity: !176, file: !22, line: 146)
!176 = !DISubprogram(name: "vfprintf", scope: !25, file: !25, line: 375, type: !177, flags: DIFlagPrototyped, spFlags: 0)
!177 = !DISubroutineType(types: !178)
!178 = !{!38, !51, !64, !179}
!179 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !180, size: 64)
!180 = !DICompositeType(tag: DW_TAG_structure_type, name: "__va_list_tag", file: !2, size: 192, flags: DIFlagFwdDecl, identifier: "_ZTS13__va_list_tag")
!181 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !17, entity: !182, file: !22, line: 147)
!182 = !DISubprogram(name: "vprintf", scope: !25, file: !25, line: 381, type: !183, flags: DIFlagPrototyped, spFlags: 0)
!183 = !DISubroutineType(types: !184)
!184 = !{!38, !64, !179}
!185 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !17, entity: !186, file: !22, line: 148)
!186 = !DISubprogram(name: "vsprintf", scope: !25, file: !25, line: 383, type: !187, flags: DIFlagPrototyped, spFlags: 0)
!187 = !DISubroutineType(types: !188)
!188 = !{!38, !59, !64, !179}
!189 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !190, entity: !191, file: !22, line: 177)
!190 = !DINamespace(name: "__gnu_cxx", scope: null)
!191 = !DISubprogram(name: "snprintf", scope: !25, file: !25, line: 388, type: !192, flags: DIFlagPrototyped, spFlags: 0)
!192 = !DISubroutineType(types: !193)
!193 = !{!38, !59, !82, !64, null}
!194 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !190, entity: !195, file: !22, line: 178)
!195 = !DISubprogram(name: "vfscanf", linkageName: "__isoc23_vfscanf", scope: !25, file: !25, line: 514, type: !177, flags: DIFlagPrototyped, spFlags: 0)
!196 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !190, entity: !197, file: !22, line: 179)
!197 = !DISubprogram(name: "vscanf", linkageName: "__isoc23_vscanf", scope: !25, file: !25, line: 519, type: !183, flags: DIFlagPrototyped, spFlags: 0)
!198 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !190, entity: !199, file: !22, line: 180)
!199 = !DISubprogram(name: "vsnprintf", scope: !25, file: !25, line: 392, type: !200, flags: DIFlagPrototyped, spFlags: 0)
!200 = !DISubroutineType(types: !201)
!201 = !{!38, !59, !82, !64, !179}
!202 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !190, entity: !203, file: !22, line: 181)
!203 = !DISubprogram(name: "vsscanf", linkageName: "__isoc23_vsscanf", scope: !25, file: !25, line: 522, type: !204, flags: DIFlagPrototyped, spFlags: 0)
!204 = !DISubroutineType(types: !205)
!205 = !{!38, !64, !64, !179}
!206 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !17, entity: !191, file: !22, line: 187)
!207 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !17, entity: !195, file: !22, line: 188)
!208 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !17, entity: !197, file: !22, line: 189)
!209 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !17, entity: !199, file: !22, line: 190)
!210 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !17, entity: !203, file: !22, line: 191)
!211 = !{i32 7, !"Dwarf Version", i32 5}
!212 = !{i32 2, !"Debug Info Version", i32 3}
!213 = !{i32 1, !"wchar_size", i32 4}
!214 = !{i32 8, !"PIC Level", i32 2}
!215 = !{i32 7, !"PIE Level", i32 2}
!216 = !{i32 7, !"uwtable", i32 2}
!217 = !{i32 7, !"frame-pointer", i32 2}
!218 = !{!"clang version 20.1.8"}
!219 = distinct !DISubprogram(name: "addNumbers", linkageName: "_Z10addNumbersii", scope: !2, file: !2, line: 3, type: !220, scopeLine: 3, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !13, retainedNodes: !222)
!220 = !DISubroutineType(types: !221)
!221 = !{!38, !38, !38}
!222 = !{}
!223 = !DILocalVariable(name: "a", arg: 1, scope: !219, file: !2, line: 3, type: !38)
!224 = !DILocation(line: 3, column: 20, scope: !219)
!225 = !DILocalVariable(name: "b", arg: 2, scope: !219, file: !2, line: 3, type: !38)
!226 = !DILocation(line: 3, column: 27, scope: !219)
!227 = !DILocation(line: 4, column: 12, scope: !219)
!228 = !DILocation(line: 4, column: 16, scope: !219)
!229 = !DILocation(line: 4, column: 14, scope: !219)
!230 = !DILocation(line: 4, column: 5, scope: !219)
!231 = distinct !DISubprogram(name: "printMessage", linkageName: "_Z12printMessagev", scope: !2, file: !2, line: 7, type: !232, scopeLine: 7, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !13)
!232 = !DISubroutineType(types: !233)
!233 = !{null}
!234 = !DILocation(line: 9, column: 1, scope: !231)
!235 = distinct !DISubprogram(name: "callPrintf", linkageName: "_Z10callPrintfv", scope: !2, file: !2, line: 11, type: !232, scopeLine: 11, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !13)
!236 = !DILocation(line: 12, column: 5, scope: !235)
!237 = !DILocation(line: 13, column: 1, scope: !235)
!238 = distinct !DISubprogram(name: "main", scope: !2, file: !2, line: 15, type: !119, scopeLine: 15, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !13, retainedNodes: !222)
!239 = !DILocalVariable(name: "result", scope: !238, file: !2, line: 16, type: !240)
!240 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !38)
!241 = !DILocation(line: 16, column: 15, scope: !238)
!242 = !DILocation(line: 16, column: 24, scope: !238)
!243 = !DILocation(line: 17, column: 42, scope: !238)
!244 = !DILocation(line: 17, column: 5, scope: !238)
!245 = !DILocation(line: 18, column: 5, scope: !238)
!246 = !DILocation(line: 19, column: 5, scope: !238)
!247 = !DILocation(line: 20, column: 5, scope: !238)
