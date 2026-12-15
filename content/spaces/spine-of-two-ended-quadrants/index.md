---
name: "Spine of two-ended quadrants"
aliases: []
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: "TopologyByExample.SpineOfQuadrants"
  module: TopologyByExample.Spaces.SpineOfTwoEndedQuadrants
---
## Definition

Let $Q$ be the [two-ended quadrant](../two-ended-quadrant/index.md) $[0, \infty)^2 \cup \{c, r\}$ with origin $o = (0, 0)$. Take the
unit interval $I = [0, 1]$ (the *spine*) and countably many copies $Q_k$ ($k \in \mathbb{N}$) of
$Q$, and attach the origin $o_k$ of $Q_k$ to the point $a_k = 1 / (k + 1) \in I$. Write $Z$ for the
resulting set, with natural inclusions $I \hookrightarrow Z$ and $Q_k \hookrightarrow Z$. A set
$U \subseteq Z$ is open if

- $U \cap I$ is open in $I$,
- $U \cap Q_k$ is open in $Q_k$ for every $k \in \mathbb{N}$, and
- whenever $0 \in U$, there exists $\varepsilon > 0$ such that $[0, \varepsilon) \subseteq U$ and
  $Q_k \subseteq U$ for every $k \in \mathbb{N}$ with $a_k < \varepsilon$.

These sets form a topology: the three conditions are preserved by unions, and by finite
intersections upon taking the minimum of the radii $\varepsilon$. Both $I$ and each copy $Q_k$ are
closed subspaces of $Z$ carrying their original topologies, and each $Q_k \setminus \{o_k\}$ is open
in $Z$.

## Description

The space is [embedded-arc connected](embedded-arc-connected.md) and
[semi-Hausdorff](semi-hausdorff.md), so it is T₁ (since
[semi-Hausdorff spaces are T₁](../../theorems/semi-hausdorff-implies-t1.md)). It is
[not locally Hausdorff](locally-hausdorff.md), because every neighbourhood of $0$ contains whole
copies $Q_k$ and hence inseparable pairs of ends, and it does not have
[unique sequential limits](unique-sequential-limits.md), because each embedded copy $Q_k$ fails
unique sequential limits.
