---
name: Submetacompact core-compact spaces of countable type are locally σ-compact
kind: implication
hypotheses: [core-compact, submetacompact, countable-type]
conclusion: locally-sigma-compact
status: lean
lean: TopologyByExample.CoreCompactSpace.locallySigmaCompact_of_submeta_countableType
---
## Statement

Every [submetacompact](../properties/submetacompact.md)
[core-compact](../properties/core-compact.md) space of
[countable type](../properties/countable-type.md) is
[locally σ-compact](../properties/locally-sigma-compact.md).

## Proof

First fix an open cover $\mathcal U$ by sets way below $X$.
The order of $x$ in this cover is the number of members containing
$x$. We show by induction on $k$ that, in every open $V\ll X$, the
points of order at most $k$ are contained in a σ-compact subset of $X$.

No point has order zero. For the induction step
[choose](way-below-interpolation.md) an open $Z$ with $V\ll Z\ll X$.
By induction a σ-compact set $K$ contains all points of order at
most $k$ in $Z$. The intersections $\bigcap P$ over all
$(k+1)$-element subfamilies $P$ of $\mathcal U$ cover $Z\setminus K$.
By the [countable subcover result](core-compact-countable-type-cover-modulo-sigma-compact.md),
countably many of these intersections cover $V\setminus L$ for some
σ-compact set $L$.

If $x\in\bigcap P$ has order at most $k+1$, no member outside $P$
contains $x$. Thus $x$ lies in the
[compact set](submetacompact-core-compact-countable-spread-subset.md)
$X\setminus\bigcup(\mathcal U\setminus P)$. Adding these compact sets
for the chosen intersections to $L$ proves the induction step.

Now cover $X$ by open sets way below $X$ and take a sequence of
refining open covers witnessing submetacompactness. Their members
are again way below $X$. Each point has finite order in some cover.
Taking the union over all covers in the sequence and all finite order
bounds therefore gives a σ-compact set containing $V$. Every point
has such an open neighbourhood $V\ll X$. $\blacksquare$
