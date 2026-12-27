// Generated from GlobalTypes.global.css
// Do not edit manually

type t = {
  "another-shared": string,
  "btn": string,
  "foo": string,
  "shared-class": string
}

%%raw("import './GlobalTypes.global.css'")

// Access class names from the fields of the css object.
// For all classes, the class name is returned as-is: no scoping.
// Classes from @import are also available.

@new external proxy: ('a, 'b) => 'c = "Proxy"
type empty = {}
%%private(
  let withProxy = (obj: empty): t =>
    proxy(
      obj,
      {
        "get": (_: empty, className: string): string => className,
      },
    )
)
let css = withProxy({})
