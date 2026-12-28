---
name: Luzin sets in crowded Polish spaces
kind: general
concerns:
  properties: [polish, has-isolated-point]
status: lean
lean: TopologyByExample.SetTheory.exists_luzin_iff
---
## Statement

Let $P$ be a nonempty [Polish](../properties/polish.md) space
with [no isolated points](../properties/has-isolated-point.md).
There is an uncountable $L\subseteq P$ meeting every meagre subset
of $P$ in a countable set if and only if
[a Luzin set exists](../axioms/exists-luzin-set.md) in Baire space.

## Proof

Identify Baire space with a
[dense $G_\delta$ subspace](crowded-polish-baire-embedding.md) $B$
of $P$. The intersection with $B$ of a nowhere dense subset of $P$
is nowhere dense in $B$, by density. Conversely, a nowhere dense
subset of $B$ is nowhere dense in $P$, since every nonempty open
subset of $P$ meets $B$. The corresponding statements for meagre
sets follow by countable unions.

Thus a Luzin set in $B$ remains one in $P$. In the other direction,
$P\setminus B$ is meagre, so intersecting a Luzin set in $P$ with
$B$ removes only countably many points. The intersection is a Luzin
set in $B$. $\blacksquare$
