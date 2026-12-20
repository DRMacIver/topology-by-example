---
name: Countably compact subsets of compact spaces with $G_\delta$ points are compact
kind: general
concerns: {properties: [compact, gdelta-points, countably-compact]}
status: lean
lean: TopologyByExample.CompactGDelta.compact_of_countablyCompact
---
## Statement

If $X$ is [compact](../properties/compact.md) with
[$G_\delta$ points](../properties/gdelta-points.md), then every
[countably compact](../properties/countably-compact.md) subset of
$X$ is compact.

## Proof

Suppose a countably compact subset $A$ has a cover by open sets
of $X$ with no finite subcover. Extend it to a maximal family
$\mathcal M$ of open sets with no finite subfamily covering $A$.
Zorn's lemma applies because any finite subfamily of the union
of a chain already lies in a single member of the chain.

By compactness of $X$, some point $x$ lies outside $\bigcup\mathcal M$.
Write $\{x\}=\bigcap_{n\in\mathbb N} U_n$ with each $U_n$ open.
Since $U_n\notin\mathcal M$, maximality gives a finite
$\mathcal F_n\subseteq\mathcal M$ with
$$
A\subseteq U_n\cup\bigcup\mathcal F_n.
$$
Each point of $A$ differs from $x$ and hence misses some $U_n$.
Thus $\bigcup_n\mathcal F_n$ is a countable cover of $A$.
A finite subcover contradicts the choice of $\mathcal M$.
$\blacksquare$
