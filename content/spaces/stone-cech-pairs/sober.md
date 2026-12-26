---
value: true
status: lean
lean: TopologyByExample.StoneCechPairs.sober
---
The [projection](results/projection.md) separates points in different
fibres by inverse images of open subsets of the
[Hausdorff space $Q$](../stone-cech-naturals/t2.md). Within a two-point
fibre $D_n$, the open set $Q$ distinguishes $p_n$ from $b_n$.
Thus $X$ is [T₀](../../properties/t0.md).

Let $F$ be a nonempty [irreducible closed set](../../glossary/irreducible-closed-set.md).
If $r(F)$ contained two distinct points, the inverse images of disjoint
open neighbourhoods would give disjoint nonempty relatively open subsets
of $F$. Thus $F$ lies in one fibre. Every fibre is closed by continuity
of $r$. If $F$ is a singleton, its point is generic. Otherwise $F=D_n$
for some $n$, and $F=\overline{\{p_n\}}$ since every open neighbourhood
of $b_n$ contains $p_n$. The generic point is unique by the T₀ property.
$\blacksquare$

In particular $X$ is [well-filtered](../../theorems/sober-implies-well-filtered.md).
