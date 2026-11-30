---
name: Extremally disconnected Hausdorff spaces are totally separated
kind: implication
hypotheses: [extremally-disconnected, t2]
conclusion: totally-separated
status: lean
lean: TopologyByExample.ExtremallyDisconnected.totallySeparatedSpace
cross_ids:
  pi-base: [T000045]
---
## Statement

Every [extremally disconnected](../properties/extremally-disconnected.md)
[Hausdorff](../properties/t2.md) space is
[totally separated](../properties/totally-separated.md).

## Proof

Let $X$ be extremally disconnected and Hausdorff, and let $x \ne y$. There are
disjoint open sets $U \ni x$ and $V \ni y$. The closure $\overline{U}$ is closed, and
it is open because $X$ is extremally disconnected. It contains $x$. It does not
contain $y$, since $V$ is an open set containing $y$ and disjoint from $U$. So
$\overline{U}$ is an open and closed set containing $x$ but not $y$, and $X$ is
totally separated by the
[equivalent form of total separatedness](../properties/totally-separated.md) by open
and closed sets. $\blacksquare$
