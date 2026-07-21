import Lake

open Lake DSL

package «lean-constructible-universe» where
  version := v!"1.0.0"

require mathlib from git
  "https://github.com/leanprover-community/mathlib4.git" @
    "eba3d887fc52c98627f4b81507c0efc3096e91b9"

@[default_target]
lean_lib ConstructibleUniverse
