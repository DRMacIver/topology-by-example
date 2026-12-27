---
name: 'Pseudonormality and the set of centres'
order: 16
status: lean
lean: TopologyByExample.Pruefer.pseudonormalSpace_iff
---
## Statement

The surface $P_A$ is [pseudonormal](../../../properties/pseudonormal.md)
if and only if $A$ is a $\lambda$-set.

## Proof

*If $A$ is a $\lambda$-set.* Let $F,K$ be disjoint closed sets with
$F$ countable. The set of centres of lines meeting $F$ is countable,
hence relatively $G_\delta$. Apply the
[separation theorem for closed sets](separating-closed-sets.md).

*If $P_A$ is pseudonormal.* For any countable $S\subseteq A$ consider
the points $[a,0]$ with $a\in S$ and those with $a\in A\setminus S$.
These two sets are [closed](closed-portions.md), disjoint and the first
is countable, so they have disjoint open neighbourhoods.
The [vertical test](vertical-test.md) makes $S$ relatively $G_\delta$. $\blacksquare$
