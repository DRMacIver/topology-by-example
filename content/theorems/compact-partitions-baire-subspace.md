---
name: Compact partitions on a copy of Baire space
kind: general
concerns: {properties: [polish, countable, compact], spaces: [baire-space]}
status: lean
lean: TopologyByExample.CompactPartitions.exists_embedding_of_uncountable
---
## Statement

Let $K$ be a [Polish space](../properties/polish.md) partitioned into
uncountably many [compact](../properties/compact.md) sets. After any
countable collection of parts has been removed, the remaining space
contains a copy of [Baire space](../spaces/baire-space/index.md)
meeting each part in a compact set.

## Proof

Let $C$ consist of the points of $K$ every neighbourhood of which
meets uncountably many parts. The complement of $C$ is the union of
those members of a countable base that meet only countably many parts.
It therefore meets only countably many parts itself. Thus $C$ is a
nonempty closed set and each nonempty relatively open subset of $C$
meets uncountably many parts.

To the specified countable collection add all parts containing a
member of a countable dense subset of $C$. Delete all the parts
in this enlarged collection from $C$, leaving a dense $G_\delta$
subset $B$ with dense complement in $C$. In particular $B$ is Polish.
No compact subset of $B$ contains a nonempty relatively open subset
$U\cap B$, with $U$ open in $C$. It would be closed in $C$, hence
would contain $U$ by density of $B$, contrary to density of $C\setminus B$.

Choose a complete compatible metric on $B$. Inside any open ball take
a concentric closed ball of half the radius. This closed ball is
complete and noncompact, so it contains an infinite sequence of points
at pairwise distances at least some $\varepsilon>0$. Take closed balls
of positive radius less than $\varepsilon/3$ around these points,
small enough to lie inside the original open ball. Repeat inside each
of the new balls, keeping diameters at level $n$ below $2^{-n}$.

Each infinite branch of this tree of balls determines one point by
completeness. Diameters tending to zero give continuity of the map
from $\mathbb N^{\mathbb N}$ to these points. Separation between
siblings implies that a convergent sequence of branch points
eventually follows a single choice at each successive level.
This gives both continuity of the inverse and closedness of the image
in $B$.

Each remaining part meets $B$ in its intersection with the closed set
$C$, which is compact. Its intersection with the copy of Baire space
is closed in that compact set, as required. $\blacksquare$
