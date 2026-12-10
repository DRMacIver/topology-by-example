# Fixed points of nonexpansive maps in reflexive Banach spaces

OpenAI wrote the original proof and Lean formalization. The [preprint and citation](https://github.com/openai/math/tree/231fff3d84657fd4e36282e32c099d048bbe6b68/preprints/Fixed-Points-of-Nonexpansive-Maps-in-Reflexive-Banach-Spaces-September-24-2026)
were released on September 24, 2026. The 86 files in this directory correspond by
name to the [upstream Lean files](https://github.com/openai/math/tree/231fff3d84657fd4e36282e32c099d048bbe6b68/lean/OAI/Analysis/Nonexpansive)
at commit `231fff3d84657fd4e36282e32c099d048bbe6b68`. These are the transitive
imports of the proof's `Main` module, including that module itself. The paper and
the separate challenge statement are not included. The upstream
[Apache 2.0 license](https://github.com/openai/math/blob/231fff3d84657fd4e36282e32c099d048bbe6b68/lean/LICENSE)
is reproduced in [LICENSE](LICENSE).

This port keeps the upstream namespaces and adapts the proof from Lean 4.34.1 to
the catalogue's pinned Lean and Mathlib. Changes include explicit module visibility,
updated Mathlib imports and theorem names, repairs to elaboration and simplification,
and removal of unused finiteness assumptions on internal lemmas. Each source
file identifies the adaptation. Upstream's files have no per-file headers and name no
individual authors; the headers here keep OpenAI's copyright and add that of
Evgenii Pavlov, the contributor responsible for this port.

From the project's `lean` directory, run
`lake build --wfail TopologyByExample.OpenProblems.Solutions.TbeOp0074` to check both
the port and the catalogue theorem. The proof and the catalogue use the same pinned
Mathlib. No external Git checkout, compiled proof object, or additional axiom is needed.

This port was made by Codex (OpenAI's AI model) under the direction of Evgenii Pavlov.
