---
name: 'Dyadic compactifications of separable countably compact groups'
kind: general
concerns:
  properties: [admits-topological-group-structure, countably-compact, separable, t2, dyadic]
status: lean
lean: TopologyByExample.Alpha.LargeTower.completion
---
## Statement

Every [separable](../properties/separable.md)
[countably compact](../properties/countably-compact.md)
[Hausdorff](../properties/t2.md)
[topological group](../properties/admits-topological-group-structure.md)
embeds as a dense subspace of a [dyadic compactum](../properties/dyadic.md).

## Proof

Let $G$ be such a group. For every identity neighbourhood $W$ there
is a finite $F$ with $G=WF$. Otherwise choose $g_n$ outside all
$Wg_i$ for $i<n$. At a cluster point of this sequence take a
neighbourhood $V$ with $VV^{-1}\subseteq W$. Two terms $g_i,g_n$
with $i<n$ in $V$ contradict the choice of $g_n$.

For any identity neighbourhood $U$, take a symmetric neighbourhood
$W$ with $W^3\subseteq U$ and $F$ as above. Then
$B=\bigcap_{f\in F}f^{-1}Wf$ is a neighbourhood of the identity.
For $g=wf$ with $w\in W$ and $f\in F$ we have
$gBg^{-1}\subseteq wWw^{-1}\subseteq U$.
This uniform bound on conjugation makes the left and right
uniformities coincide.

The common uniformity is totally bounded by the finite translates.
Multiplication and inversion are uniformly continuous for it, so
they extend to the Hausdorff completion. The group identities hold
there by density. The completion is compact by total boundedness
and completeness, and
[compact Hausdorff groups are dyadic](compact-t2-topological-group-implies-dyadic.md).
$\blacksquare$
