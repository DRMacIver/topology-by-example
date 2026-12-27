---
name: 'Ultraconnected spaces are strongly star-compact'
kind: implication
hypotheses: [ultraconnected]
conclusion: strongly-star-compact
status: lean
lean: TopologyByExample.StarCover.StronglyStarCompact.of_ultraconnected
---
## Statement

Every [ultraconnected](../properties/ultraconnected.md) space
is [strongly star-compact](../properties/strongly-star-compact.md).

## Proof

Take any open cover. If $X$ is empty, choose the empty set.
Otherwise fix a point $p\in X$. For each $x\in X$ the closures
of $\{p\}$ and $\{x\}$ meet at some $z$. A cover member containing
$z$ contains both $p$ and $x$. Thus the star of $\{p\}$ is $X$. $\blacksquare$
