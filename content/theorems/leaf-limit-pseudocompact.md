---
name: A dense compact subspace of the leaf limit extension
kind: transfer
operator: leaf-limit
clauses:
  - [arg1.has-isolated-point, result.pseudocompact]
status: lean
lean: TopologyByExample.LeafLimit.pseudocompact
lean_proof: 'or_iff_not_imp_left.mpr fun h ↦ TopologyByExample.LeafLimit.pseudocompact h'
---
## Statement

If $X$ has no isolated points, the [leaf limit extension](../operators/leaf-limit.md)
is pseudocompact.

## Proof

The tip and all the leaves form a compact subspace, since each
neighbourhood of the tip contains almost all leaves. This subspace
is dense, since each neighbourhood of an original point $x$ contains
the leaves over a punctured neighbourhood of $x$, which is nonempty.
The image of this compact subspace under a continuous real function
is closed and bounded, so it contains the whole range. $\blacksquare$
