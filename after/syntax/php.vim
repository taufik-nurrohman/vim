" Add missing modern PHP feature(s) to the syntax

syntax keyword phpClasses
    \ AddressInfo
    \ CurlHandle
    \ CurlMultiHandle
    \ CurlShareHandle
    \ DateError
    \ DateException
    \ DateInvalidOperationException
    \ DateInvalidTimeZoneException
    \ DateMalformedIntervalStringException
    \ DateMalformedPeriodStringException
    \ DateMalformedStringException
    \ DateObjectError
    \ DateRangeError
    \ Fiber
    \ FiberError
    \ FTP\Connection
    \ Override
    \ PhpToken
    \ Random\BrokenRandomEngineError
    \ Random\CryptoSafeEngine
    \ Random\Engine
    \ Random\Engine\Mt19937
    \ Random\Engine\PcgOneseq128XslRr64
    \ Random\Engine\Secure
    \ Random\Engine\Xoshiro256StarStar
    \ Random\RandomError
    \ Random\RandomException
    \ Random\Randomizer
    \ ReflectionEnum
    \ ReflectionEnumBackedCase
    \ ReflectionEnumUnitCase
    \ SensitiveParameter
    \ SensitiveParameterValue
    \ Stringable
    \ UnhandledMatchError
    \ UnitEnum
    \ ValueError
    \ WeakMap

syn keyword phpConstants
    \ FILEINFO_CONTINUE
    \ FILEINFO_MIME
    \ FILEINFO_MIME_ENCODING
    \ FILEINFO_MIME_TYPE
    \ FILEINFO_NONE
    \ FILEINFO_PRESERVE_ATIME
    \ FILEINFO_RAW
    \ FILEINFO_SYMLINK
    \ FILTER_FLAG_ALLOW_FRACTION
    \ FILTER_FLAG_ALLOW_SCIENTIFIC
    \ FILTER_FLAG_ALLOW_THOUSAND
    \ FILTER_FLAG_EMAIL_UNICODE
    \ FILTER_FLAG_EMPTY_STRING_NULL
    \ FILTER_FLAG_ENCODE_AMP
    \ FILTER_FLAG_GLOBAL_RANGE
    \ FILTER_FLAG_HOSTNAME
    \ FILTER_FLAG_IPV4
    \ FILTER_FLAG_IPV4
    \ FILTER_FLAG_IPV6
    \ FILTER_FLAG_IPV6
    \ FILTER_FLAG_NO_ENCODE_QUOTES
    \ FILTER_FLAG_NO_PRIV_RANGE
    \ FILTER_FLAG_NO_RES_RANGE
    \ FILTER_FLAG_PATH_REQUIRED
    \ FILTER_FLAG_QUERY_REQUIRED
    \ FILTER_FORCE_ARRAY
    \ FILTER_NULL_ON_FAILURE
    \ FILTER_REQUIRE_ARRAY
    \ FILTER_REQUIRE_SCALAR
    \ FILTER_VALIDATE_BOOL
    \ FILTER_VALIDATE_BOOLEAN
    \ FILTER_VALIDATE_EMAIL
    \ FILTER_VALIDATE_FLOAT
    \ FILTER_VALIDATE_INT
    \ FILTER_VALIDATE_IP
    \ FILTER_VALIDATE_MAC
    \ FILTER_VALIDATE_REGEXP
    \ FILTER_VALIDATE_URL
    \ MB_ONIGURUMA_VERSION
    \ T_NAME_FULLY_QUALIFIED

syntax keyword phpFunctions
    \ array_all
    \ array_any
    \ array_find
    \ array_find_key
    \ array_first
    \ array_is_list
    \ array_last
    \ enum_exists
    \ fdatasync
    \ fdiv
    \ filter_id
    \ filter_input
    \ filter_input_array
    \ filter_list
    \ filter_var
    \ filter_var_array
    \ finfo_buffer
    \ finfo_close
    \ finfo_file
    \ finfo_get_flags
    \ finfo_get_options
    \ finfo_open
    \ finfo_set_flags
    \ finfo_set_options
    \ fsync
    \ get_debug_type
    \ json_validate
    \ mb_lcfirst
    \ mb_ltrim
    \ mb_rtrim
    \ mb_str_pad
    \ mb_str_split
    \ mb_trim
    \ mb_ucfirst
    \ mime_content_type
    \ mysqli_execute_query
    \ mysqli_fetch_column
    \ str_contains
    \ str_ends_with
    \ str_starts_with

syntax keyword phpKeyword
    \ fn
    \ match

" Bug fix(es)
syn match phpUseNsSep /\\/ contained display
syn keyword phpInclude use contained
    \ nextgroup=phpUseKind,phpUseName skipwhite skipempty
syn keyword phpUseKind function const contained
    \ nextgroup=phpUseName skipwhite skipempty
syn match phpUseName /\(\\\|\h\w*\)*\h\w*/ contained
    \ contains=phpUseNsSep
    \ nextgroup=phpUseAsKw,phpUseComma skipwhite skipempty
syn keyword phpUseAsKw as contained
    \ nextgroup=phpUseAliasName skipwhite skipempty
syn match phpUseAliasName /\h\w*/ contained
    \ nextgroup=phpUseComma skipwhite skipempty
syn match phpUseComma /,/ contained
    \ nextgroup=phpUseName skipwhite skipempty
hi def link phpUseKind Keyword
hi def link phpUseAsKw Keyword
hi def link phpUseNsSep phpClass
hi def link phpUseName phpClass
hi def link phpUseAliasName phpClass
hi def link phpUseComma Delimiter