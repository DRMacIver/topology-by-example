---
name: Normality for pseudonormal locally relatively compact Lindelöf spaces with the T₀ property
kind: implication
hypotheses: [lindelof, locally-relatively-compact, pseudonormal, t0]
conclusion: normal
status: lean
lean: TopologyByExample.MinimalSeparation.local_t0
---
## Statement

Suppose a [pseudonormal](../properties/pseudonormal.md) space with
[the T₀ property](../properties/t0.md)
is [Lindelöf](../properties/lindelof.md) and [locally relatively compact](../properties/locally-relatively-compact.md).
Then it is [normal](../properties/normal.md).

## Proof

Every indistinguishability class is a singleton.
Each point has a closed compact neighbourhood containing its closure,
so the point closure is compact.

For disjoint closed sets $A,B$, the [minimal closed set argument](minimal-closed-set-separation.md)
gives each point of $A$ an open neighbourhood whose closure misses $B$.
Do the same with $A,B$ interchanged. As closed subspaces are Lindelöf,
take countable subcovers $U_n$ of $A$ and $V_n$ of $B$. Remove the
closures of $V_0,\ldots,V_n$ from $U_n$, and symmetrically remove
the closures of $U_0,\ldots,U_n$ from $V_n$. The two resulting unions
are disjoint open neighbourhoods. $\blacksquare$
