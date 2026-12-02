---
name: Compact subsets of concentrated sets are countable
kind: general
status: lean
lean: TopologyByExample.ScaleSets.countable_compact_of_concentrated
references:
- source: tsaban-2017-selection
  locator: Lemma 1.5
- source: tsaban-zdomskyy-2010-scales
  locator: Lemma 2.19 and Theorem 2.20
---
## Statement

Suppose $A\subseteq2^{\mathbb N}$ is [$\kappa$-concentrated](bounding-scale-concentration.md) on a countable set $Q\subseteq2^{\mathbb N}$, where $\kappa\leq\mathfrak c$.
Every compact subset of $A$ is countable.

## Proof

Suppose a compact $K\subseteq A$ is uncountable.
First it contains a nonempty perfect subset.
To see this, use a countable base and remove the union of all basic open sets having countable intersection with $K$.
Only countably many points of $K$ are removed.
The remaining set $P$ is nonempty and closed, and every neighbourhood of one of its points meets $K$ uncountably.
Removing the countably many discarded points leaves other points of $P$ in that neighbourhood, so $P$ has no isolated points.

The [perfect-set construction](perfect-complete-metric-cantor-injection.md) gives a continuous injection of Cantor space into $P$.
Its image contains a further Cantor copy disjoint from $Q$.
Indeed, identify Cantor space with the countable product of copies of itself.
The inverse image of $Q$ is countable, so its first-coordinate projection omits some binary sequence $y$.
The set of tuples whose first coordinate is $y$ and whose remaining coordinates are all equal to a freely varying binary sequence is a Cantor copy avoiding that inverse image.

Let $C\subseteq K$ be the resulting copy.
It is compact, has cardinality $\mathfrak c$, and misses $Q$.
Its complement is an open set containing $Q$.
Concentration gives $|A\cap C|<\kappa\leq\mathfrak c$, contradicting $C\subseteq A$ and $|C|=\mathfrak c$. $\blacksquare$
