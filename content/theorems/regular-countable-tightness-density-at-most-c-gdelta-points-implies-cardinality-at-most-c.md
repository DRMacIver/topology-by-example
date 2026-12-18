---
name: Small dense sets bound cardinality in regular spaces of countable tightness with $G_\delta$ points
kind: implication
hypotheses: [regular, countable-tightness, density-at-most-c, gdelta-points]
conclusion: cardinality-at-most-c
status: lean
lean: TopologyByExample.SmallNetworks.tight
---
## Statement

A [regular](../properties/regular.md) space with
[countable tightness](../properties/countable-tightness.md),
[density at most the continuum](../properties/density-at-most-c.md)
and [$G_\delta$ points](../properties/gdelta-points.md) has
[cardinality at most the continuum](../properties/cardinality-at-most-c.md).

## Proof

Let $D$ be dense with $|D|\leq\mathfrak c$. For any open neighbourhood
$U$ of a point $x$, choose a closed neighbourhood $K$ of $x$ inside $U$.
Then $x$ belongs to the closure of $D\cap\operatorname{int}K$.
By countable tightness there is a countable subset $C$ of this intersection
with $x\in\overline C\subseteq K\subseteq U$.

Apply this construction to a sequence of open sets intersecting in
$\{x\}$. The resulting sequence of countable subsets of $D$ determines
$x$ as the unique point common to their closures. There are at most
$(\mathfrak c^{\aleph_0})^{\aleph_0}=\mathfrak c$ possible sequences.
$\blacksquare$
