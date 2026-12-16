---
name: Rational acyclicity of cocountable copies
kind: transfer
operator: cocountable-copies
clauses:
  - [~result.rationally-acyclic, arg1.rationally-acyclic]
  - [~arg1.rationally-acyclic, result.rationally-acyclic]
status: lean
lean: TopologyByExample.CocountableCopies.rational_iff
lean_proof: "⟨TopologyByExample.CocountableCopies.rational_iff.mp, TopologyByExample.CocountableCopies.rational_iff.mpr⟩"
---
## Statement

The space $E(X)$ of [cocountable copies](../operators/cocountable-copies.md)
is [rationally acyclic](../properties/rationally-acyclic.md)
if and only if $X$ is.

## Proof

The two spaces are simultaneously empty or nonempty and
[path connectedness](cocountable-copies-path-connected.md) passes
in both directions. Their rational homology groups in every positive
degree are [isomorphic](cocountable-copies-homology.md). $\blacksquare$
