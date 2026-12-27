---
name: 'Compactness of a discrete tail extension'
kind: transfer
operator: discrete-tail-extension
clauses:
  - [~result.compact, arg1.finite]
  - [~arg1.finite, result.compact]
status: lean
lean: TopologyByExample.DiscreteTailExtension.compact_iff
lean_proof: >-
  ⟨TopologyByExample.DiscreteTailExtension.compact_iff.mp,
  TopologyByExample.DiscreteTailExtension.compact_iff.mpr⟩
---
## Statement

The [discrete tail extension](../operators/discrete-tail-extension.md)
$D_\omega(X)$ is [compact](../properties/compact.md) if and only if
$X$ is [finite](../properties/finite.md).

## Proof

A compact extension is pseudocompact, so
[each row is finite](discrete-tail-extension-pseudocompact.md).
Conversely, for each $x\in X$ the leaves $d(x,n)$ together with their
limit $x$ form a compact subspace. For finite $X$ the extension is a
finite union of such subspaces. $\blacksquare$
