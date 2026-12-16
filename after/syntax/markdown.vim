unlet! b:current_syntax
syn include @markdownYaml syntax/yaml.vim
let b:current_syntax = 'markdown'

syn region markdownFrontmatter
    \ start=/\%^---\s*$/ end=/^\(---\|\.\.\.\)\s*$/
    \ keepend contains=@markdownYaml

hi def link markdownFrontmatter Delimiter