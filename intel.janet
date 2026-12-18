# Pure-Janet JetBrains-style language intelligence for php.

(def- php-keywords ["abstract" "and" "array" "as" "break" "callable" "case" "catch" "class" "clone" "const" "continue" "declare" "default" "do" "echo" "else" "elseif" "empty" "enum" "extends" "false" "final" "finally" "fn" "for" "foreach" "function" "global" "if" "implements" "include" "instanceof" "interface" "isset" "match" "namespace" "new" "null" "or" "private" "protected" "public" "readonly" "require" "return" "static" "switch" "throw" "trait" "true" "try" "unset" "use" "var" "while" "yield"])
(def- php-stdlib ["array_map" "array_filter" "array_reduce" "count" "strlen" "explode" "implode" "json_encode" "json_decode" "var_dump"])
(def- php-symbol-rules [["function " "function"] ["public function " "method"] ["private function " "method"] ["protected function " "method"] ["class " "class"] ["interface " "interface"] ["trait " "interface"] ["enum " "enum"] ["namespace " "module"]])
(def- php-import-prefixes ["use " "require " "require_once " "include "])

(lang-intel/define "php"
  {:keywords php-keywords
    :completions (janet-intel/context-completions "php" php-stdlib)
    :formatter (fn [text &] (janet-format/brace text {:indent 4}))
    :analyze (fn [buf path text]
               (janet-intel/analyze-text "php" buf path text php-symbol-rules php-import-prefixes))
    :hover (janet-intel/hover-with-ast "php")
    :inspections [(janet-intel/todo-inspection "php")
                  (janet-intel/trailing-ws-inspection "php")]
    :intentions [(janet-intel/flip-eq-intention "php")
                 (janet-intel/doc-comment-intention "php" "//")]})
