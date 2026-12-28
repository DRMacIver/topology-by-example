---
name: Convergent selections in the Katětov extension
kind: transfer
operator: katetov-extension
clauses:
  - [~arg1.selectively-sequentially-pseudocompact, result.selectively-sequentially-pseudocompact]
  - [~arg1.t1, ~result.selectively-sequentially-pseudocompact, arg1.selectively-sequentially-pseudocompact]
status: lean
lean: TopologyByExample.KatetovExtension.selectivelySequential
lean_proof: >-
  ⟨TopologyByExample.KatetovExtension.selectivelySequential,
  fun ht h ↦ @TopologyByExample.KatetovExtension.reflect_selectivelySequential _ _ ht h⟩
---
## Statement

[Selective sequential pseudocompactness](../properties/selectively-sequentially-pseudocompact.md)
passes from a space $X$ to its
[Katětov extension](../operators/katetov-extension.md).
For [$T_1$ spaces](../properties/t1.md) it passes back as well.

## Proof

The forward implication follows from
[density](katetov-extension-dense.md) and the
[dense image theorem](selectively-sequentially-pseudocompact-dense-images.md).

Conversely, a sequence of nonempty open sets in $X$ consists of
[open sets in the extension](katetov-extension-embedding.md).
Take a selection admitting a convergent subsequence in the extension.
Its limit belongs to $X$ by
[sequential closedness](katetov-extension-sequential-t1.md).
$\blacksquare$
