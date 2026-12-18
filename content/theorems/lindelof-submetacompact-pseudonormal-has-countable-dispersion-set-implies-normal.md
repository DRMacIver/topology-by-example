---
name: Normality for pseudonormal submetacompact Lindelöf spaces with a countable dispersion set
kind: implication
hypotheses: [lindelof, submetacompact, pseudonormal, has-countable-dispersion-set]
conclusion: normal
status: lean
lean: TopologyByExample.MinimalSeparation.submeta_dispersion
---
## Statement

Suppose a [pseudonormal](../properties/pseudonormal.md) space with
[a countable dispersion set](../properties/has-countable-dispersion-set.md)
is [Lindelöf](../properties/lindelof.md) and [submetacompact](../properties/submetacompact.md).
Then it is [normal](../properties/normal.md).

## Proof

Outside a countable dispersion set each indistinguishability class contains at most one point, since indistinguishable pairs are connected.
Point closures are compact by the [finite refinement argument](t0-submetacompact-nonempty-implies-has-closed-point.md).

For disjoint closed sets $A,B$, the [minimal closed set argument](minimal-closed-set-separation.md)
gives each point of $A$ an open neighbourhood whose closure misses $B$.
Do the same with $A,B$ interchanged. As closed subspaces are Lindelöf,
take countable subcovers $U_n$ of $A$ and $V_n$ of $B$. Remove the
closures of $V_0,\ldots,V_n$ from $U_n$, and symmetrically remove
the closures of $U_0,\ldots,U_n$ from $V_n$. The two resulting unions
are disjoint open neighbourhoods. $\blacksquare$
