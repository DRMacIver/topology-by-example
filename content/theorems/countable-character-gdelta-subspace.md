---
name: 'Lifting a countable local base from a $G_\delta$ subspace'
kind: general
status: lean
lean: TopologyByExample.CompactHausdorff.countable_character_of_isGδ
concerns:
  properties: [countably-compact, regular, t2, first-countable]
---
## Statement

Let $H$ be a $G_\delta$ subspace of a
[countably compact](../properties/countably-compact.md)
[regular](../properties/regular.md) [Hausdorff](../properties/t2.md) space $X$. A point of countable
character in $H$ has countable character in $X$.

## Proof

Write $H=\bigcap_n U_n$ with each $U_n$ open, and choose open sets
$V_n$ of $X$ whose traces on $H$ form a local base at the point $x$.
By regularity choose decreasing open neighbourhoods $W_n$ of $x$ with
$\overline{W_n}\subseteq U_n\cap V_n$. The intersection of their
closures is contained in $H$ and then in every $H\cap V_n$, so it
consists of $x$ alone.

If an open neighbourhood of $x$ contains none of the $W_n$, its closed
complement meets every $\overline{W_n}$. Countable compactness gives a
point of the complement in their intersection, a contradiction. $\blacksquare$
