# mantoc

manページのセクションヘッダーを表示するBashスクリプトです。引数にmanページのページ名を指定して実行すると、そのmanページのセクションヘッダーのリストを表示します。

```
$ mantoc ls
NAME
SYNOPSIS
DESCRIPTION
ENVIRONMENT
EXIT STATUS
EXAMPLES
COMPATIBILITY
LEGACY DESCRIPTION
SEE ALSO
STANDARDS
HISTORY
BUGS
```

`-s` オプションを指定するとサブセクションも表示されます。

```
$ mantoc -s ls
NAME
SYNOPSIS
DESCRIPTION
  The Long Format
ENVIRONMENT
EXIT STATUS
EXAMPLES
COMPATIBILITY
LEGACY DESCRIPTION
SEE ALSO
STANDARDS
HISTORY
BUGS
```

`-j` オプションを指定すると数字とともにセクションヘッダーのリストが表示され、最後に数字を入力ためのプロンプトが表示されます。このプロンプトにセクションヘッダーの数字を入力すると、manページの該当セクションにジャンプします。

```
$ mantoc -j ls
   1 NAME
   2 SYNOPSIS
   3 DESCRIPTION
   4 ENVIRONMENT
   5 EXIT STATUS
   6 EXAMPLES
   7 COMPATIBILITY
   8 LEGACY DESCRIPTION
   9 SEE ALSO
  10 STANDARDS
  11 HISTORY
  12 BUGS
Number: 6
# --> lsコマンドのmanページのEXAMPLES セクションを表示
```

`-s`, `-j`オプションは同時に指定可能です。

## Install

mantocファイルをPATH環境変数の通ったディレクトリに置き、実行権限を付与してください。
