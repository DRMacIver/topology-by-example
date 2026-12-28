---
name: Quasicomponents of duplicates with uncountable fibres
kind: transfer
operator: uncountable-duplicate
clauses:
  - [~result.connected-quasicomponents, arg1.connected-quasicomponents]
status: lean
lean: TopologyByExample.UncountableDuplicate.connectedQuasicomponents
lean_proof: 'fun _ ↦ TopologyByExample.UncountableDuplicate.connectedQuasicomponents'
---
## Statement

If the [duplicate with uncountable fibres](../operators/uncountable-duplicate.md)
of $X$ has [connected quasicomponents](../properties/connected-quasicomponents.md),
then so does $X$.

## Proof

Suppose $x$ and $y$ lie in different components of $X$. Their
copies $i(x)$ and $i(y)$ must lie in different components of the
duplicate, since projection takes connected sets to connected
sets. Restrict a clopen set separating $i(x)$ and $i(y)$ to
the original copy to get a clopen set separating $x$ and $y$.
$\blacksquare$
