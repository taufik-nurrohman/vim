unlet! b:current_syntax
syn include @textYaml syntax/yaml.vim
let b:current_syntax = 'text'

syn region textFrontmatter
    \ start=/\%^---\s*$/ end=/^\(---\|\.\.\.\)\s*$/
    \ keepend contains=@textYaml

hi def link textFrontmatter Delimiter