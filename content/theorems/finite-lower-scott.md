---
name: Scott topology on a finite lower Vietoris hyperspace
kind: transfer
operator: finite-lower
clauses:
  - [~arg1.discrete, result.scott]
  - [~arg1.t1, ~result.scott, arg1.discrete]
status: lean
lean: TopologyByExample.FiniteLower.scott_of_discrete
lean_proof: >-
  ⟨fun h ↦ @TopologyByExample.FiniteLower.scott_of_discrete X _ h,
  fun h k ↦ @TopologyByExample.FiniteLower.discrete_of_scott X _ h k⟩
---
## Statement

The [finite lower Vietoris hyperspace](../operators/finite-lower.md)
of a discrete space carries the [Scott topology](../properties/scott.md).
Conversely, if $X$ is $T_1$ and the hyperspace carries the Scott topology
then $X$ is discrete.

## Proof

For a $T_1$ space $X$ the order is [inclusion](finite-lower-t-d.md).
Every directed family with a supremum has a
[greatest member](finite-lower-bounded-directed.md), since the supremum
is a finite bound. Thus the Scott-open families are exactly the upper
sets under inclusion.

*If $X$ is discrete*, for each nonempty finite $A$ the principal upper
set is the open family $\bigcap_{x\in A}H(\{x\})$. Every upper set is a
union of these. All open families are upper sets, proving equality of
the two topologies.

*If the hyperspace is Scott* and $X$ is $T_1$, then $H(S)$ is open for
every $S\subseteq X$. Its preimage $S$ under the
[singleton map](finite-lower-frechet-urysohn.md) is open. $\blacksquare$
