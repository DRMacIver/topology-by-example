---
name: An obstruction to complete normality in the finite upper hyperspace
kind: transfer
operator: finite-upper
clauses:
  - [~arg1.t1, ~result.completely-normal, arg1.finite]
status: lean
lean: TopologyByExample.FiniteUpper.finite_of_completelyNormal
lean_proof: 'fun h k ↦ @TopologyByExample.FiniteUpper.finite_of_completelyNormal X _ h k'
---
## Statement

The [finite upper hyperspace](../operators/finite-upper.md) of an
infinite $T_1$ space fails to be completely normal.

## Proof

Choose distinct points $x,y,z$. The singletons of $A=\{x,y\}$ and
$B=\{x,z\}$ are separated sets, since the boxes of the complements
of $\{z\}$ and $\{y\}$ each contain one of $A,B$ and miss the other.
But every neighbourhood of either contains $\{x\}$, so they have no
disjoint neighbourhoods. $\blacksquare$
