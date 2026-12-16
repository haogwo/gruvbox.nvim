; extends

; VSCode's C++ grammar scopes `typedef` as keyword.other.typedef.cpp, which uses
; the generic keyword color rather than storage.type.
((type_definition
  "typedef" @keyword)
  (#set! priority 110))
