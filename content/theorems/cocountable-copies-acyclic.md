---
name: Acyclicity of cocountable copies
kind: transfer
operator: cocountable-copies
clauses:
  - [~result.acyclic, arg1.acyclic]
  - [~arg1.acyclic, result.acyclic]
status: lean
lean: TopologyByExample.CocountableCopies.acyclic_iff
lean_proof: "⟨TopologyByExample.CocountableCopies.acyclic_iff.mp, TopologyByExample.CocountableCopies.acyclic_iff.mpr⟩"
---
## Statement

The space $E(X)$ of [cocountable copies](../operators/cocountable-copies.md)
is [acyclic](../properties/acyclic.md)
if and only if $X$ is.

## Proof

The two spaces are simultaneously empty or nonempty and
[path connectedness](cocountable-copies-path-connected.md) passes
in both directions. Their integral homology groups in every positive
degree are [isomorphic](cocountable-copies-homology.md). $\blacksquare$
