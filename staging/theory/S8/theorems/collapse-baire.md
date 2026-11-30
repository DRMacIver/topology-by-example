---
name: Collapsing a closed set with empty interior in a Baire space gives a Baire space
kind: general
status: lean
lean: TopologyByExample.Collapse.baireSpace
concerns:
  properties: [baire]
---
## Statement

Let $X$ be a [Baire space](../properties/baire.md) and $A \subseteq X$ a closed set with empty
interior. Then the quotient space $X/A$, obtained by identifying all points of $A$ with each
other, is a Baire space.

## Proof

Write $\pi$ for the quotient map, and let $G_0, G_1, \ldots$ be dense open subsets of $X/A$. Each
$\pi^{-1}(G_n)$ is open. It is dense: if $V \subseteq X$ is open and nonempty, then
$V \setminus A$ is open and nonempty (as $A$ has empty interior) and misses $A$, so its image is
open in $X/A$ and nonempty, and meets $G_n$ at a point $\pi(y)$ with $y \in V \setminus A$; then
$y \in V \cap \pi^{-1}(G_n)$. As $X$ is a Baire space, $\bigcap_n \pi^{-1}(G_n)$ is dense in $X$.
Its image under the continuous surjection $\pi$ is dense in $X/A$ and is contained in
$\bigcap_n G_n$. $\blacksquare$
