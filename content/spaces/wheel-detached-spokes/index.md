---
name: "Wheel with detached spokes"
aliases: []
cross_ids:
  pi-base: S000228
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: "TopologyByExample.WheelDetachedSpokes"
  module: TopologyByExample.Spaces.WheelDetachedSpokes
---
## Definition

Fix an enumeration $q_0, q_1, q_2, \dots$ of the rational numbers, each appearing once, and let
$u_n = (\cos q_n, \sin q_n)$, a point of the unit circle. The points $u_n$ are pairwise distinct:
if $u_m = u_n$, then $\cos(q_m - q_n) = \cos q_m \cos q_n + \sin q_m \sin q_n = 1$, so
$q_m - q_n = 2\pi k$ for some integer $k$, and $k = 0$ since $\pi$ is irrational; so $q_m = q_n$ and $m = n$. The $n$-th *spoke*
is the segment
$$A_n = \bigl\{t u_n : 2^{-(n + 1)} \le t \le 1\bigr\},$$
and the **wheel with detached spokes** is
$$W = \{o\} \cup \bigcup_{n \ge 0} A_n,$$
where $o = (0, 0)$ is the origin (the *hub*), with the subspace topology of the plane.

## Description

The spokes are pairwise disjoint and none of them contains the hub $o$, but they come arbitrarily
close to it, and each point of a spoke is a limit of points of other spokes. As a result $W$ is
[connected](connected.md), yet a connected set that stays away from $o$ lies in a single spoke: $W$ is
[not locally connected](locally-connected.md) and [not path connected](path-connected.md). Each spoke
is [nowhere dense in $W$](results/spoke-nowhere-dense.md), and so is the hub, so $W$ is a countable
union of nowhere dense sets and is [not of second category](second-category.md). It is
[metrizable](metrizable.md) and [σ-compact](sigma-compact.md), and it is
[not totally path disconnected](totally-path-disconnected.md).
