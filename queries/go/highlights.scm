; extends

; VSCode's Go grammar colors `type` as a keyword, while `struct` and
; `interface` keep the language-specific @keyword.type color.
((type_declaration
  "type" @keyword)
  (#set! priority 110))
