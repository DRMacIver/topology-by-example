---
name: Compact closures in nonmeagre open sets
kind: general
concerns:
  properties: [submetacompact, core-compact, second-category]
status: lean
lean: TopologyByExample.CoreCompactSpace.exists_compact_closure_of_not_isMeagre
---
## Statement

In a [submetacompact](../properties/submetacompact.md)
[core-compact](../properties/core-compact.md) space, each nonmeagre
open set contains a nonempty open set with compact closure.

## Proof

Let $O$ be nonmeagre and open. Cover $X$ by open sets way below $X$.
Take refining open covers $\mathcal V_n$ such that each point has
finite multiplicity in at least one of them.

For $n,m\in\mathbb N$, let $F_{n,m}$ consist of the points of $O$
in exactly $m$ members of $\mathcal V_n$. Since these sets cover $O$,
one has closure with nonempty interior. Choose a point of $F_{n,m}$
in this interior, and intersect the interior with $O$ and the $m$
members containing the point. This gives a nonempty open set $W$.
No further member of $\mathcal V_n$ meets $W$, since it would then
meet $F_{n,m}$ inside $W$.

Every member of $\mathcal V_n$ containing a point of $\overline W$
meets $W$. Thus the $m$ members cover $\overline W$, so finitely
many sets way below $X$ cover it. To any open cover of $\overline W$
by ambient open sets adjoin $X\setminus\overline W$. Finitely many
members of this enlarged cover suffice for each of those finitely
many sets. Discarding the added open set leaves a finite subcover of
$\overline W$. $\blacksquare$
