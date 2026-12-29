import Lake
open Lake DSL

package «erdos-139-replay» where
  leanOptions := #[
    ⟨`pp.unicode.fun, true⟩,
    ⟨`relaxedAutoImplicit, false⟩,
    ⟨`weak.linter.mathlibStandardSet, true⟩,
    ⟨`maxSynthPendingDepth, 3⟩
  ]

require mathlib from git "https://github.com/leanprover-community/mathlib4.git" @ "v4.33.0"

@[default_target]
lean_lib Erdos139Replay where
  srcDir := "src"
  globs := #[.one `FC139, .one `Erdos139Bridge,
              .submodules `ErdosProblems, .submodules `Wikipedia]
