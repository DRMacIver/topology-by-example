---
name: 'The cofinite layer extension is nodec iff the original space is discrete'
kind: transfer
operator: cofinite-layer
clauses:
  - [~result.nodec, arg1.discrete]
  - [~arg1.discrete, result.nodec]
status: lean
lean: TopologyByExample.CofiniteLayer.nodec_iff
lean_proof: >-
  ⟨TopologyByExample.CofiniteLayer.nodec_iff.mp,
  TopologyByExample.CofiniteLayer.nodec_iff.mpr⟩
---
## Statement

The [cofinite layer extension](../operators/cofinite-layer.md) $L(X)$
is [nodec](../properties/nodec.md) if and only if $X$ is
[discrete](../properties/discrete.md).

## Proof

The subspace $X$ is closed and nowhere dense. The nodec condition
would therefore make every subset of $X$ closed.

Conversely suppose $X$ is discrete and $A$ is nowhere dense in $L(X)$.
The nonempty open complement of $\overline A$ omits only finitely many
points of the added layer, so $A$ meets that layer in a finite set of
closed points. Its trace on $X$ is also closed since $X$ is closed and
discrete. Thus $A$ is closed. $\blacksquare$
