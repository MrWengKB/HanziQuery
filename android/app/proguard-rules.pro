# R8 规则（release 版：APK 和 AAB 都用）
# MainActivity 由清单引用，AGP 会自动保留；androidx.webkit 自带 consumer 规则。
# 这个 App 没有用到反射或序列化，所以只需要下面几条。

# 崩溃报告里保留行号，方便用 mapping.txt 还原（文件名统一改成 SourceFile）
-keepattributes SourceFile,LineNumberTable
-renamesourcefileattribute SourceFile

# 网页通过 addJavascriptInterface 调用的方法不能被改名或删除（目前没用到，以后加了也安全）
-keepclassmembers class * {
    @android.webkit.JavascriptInterface <methods>;
}
-keepattributes JavascriptInterface

# WebViewClient / WebChromeClient 的回调由系统调用，保留方法名
-keepclassmembers class * extends android.webkit.WebViewClient {
    public *;
}
-keepclassmembers class * extends android.webkit.WebChromeClient {
    public *;
}
