---
name: "Circle wedge half-plane with a cluster sequence"
aliases: []
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: "TopologyByExample.CircleHalfPlaneCluster.Space"
  module: TopologyByExample.Spaces.CircleHalfPlaneClusterSequence
---
## Definition

Let $H = \{(x, y) \in \mathbb{R}^2 : y \ge 0\}$ be the closed upper half-plane, let
$S^1 = \{(x, y) \in \mathbb{R}^2 : x^2 + (y + 1)^2 = 1\}$ be the unit circle tangent to $H$ at
$o = (0, 0)$, and let $E = S^1 \cup H \subseteq \mathbb{R}^2$ carry the Euclidean subspace
topology. Inside $H$, let $d_n = (0, n + 2)$ for $n \in \mathbb{N}$ and put
$D = \{d_n : n \in \mathbb{N}\}$.

The **circle wedge half-plane with a cluster sequence** is the set $E$ with the topology $\tau$
whose open sets are the Euclidean-open subsets $U \subseteq E$ such that whenever $U \cap D$ is
nonempty, $D \setminus U$ is finite. This is a topology: $E$ satisfies the condition vacuously; if
$U$ and $V$ are in $\tau$ and $(U \cap V) \cap D$ is nonempty, then both $U$ and $V$ meet $D$, so
$D \setminus (U \cap V) = (D \setminus U) \cup (D \setminus V)$ is finite; and if a union of
members of $\tau$ meets $D$, some member does, so the union omits at most finitely many points of
$D$.

## Description

The space is [connected by embedded arcs](embedded-arc-connected.md) (hence
[T₁](../../theorems/embedded-arc-connected-implies-t1.md)) and [semiregular](semiregular.md).
Because the subspace topology on $D$ is cofinite, it is [not weak Hausdorff](weak-hausdorff.md)
(hence [not CGWH](../../theorems/cgwh-implies-weak-hausdorff.md),
[not KC](../../theorems/kc-space-implies-weak-hausdorff.md),
[not $k_1$-Hausdorff](../../theorems/k1-hausdorff-implies-kc-space.md),
[not Hausdorff](../../theorems/t2-implies-kc.md), and
[not R₁](../../theorems/r1-t0-implies-t2.md)), [not $k_2$-Hausdorff](k2-hausdorff.md),
[not locally Hausdorff](locally-hausdorff.md), [not sober](sober.md),
[not first countable](first-countable.md), and [not homogeneous](homogeneous.md) (hence
[not bihomogeneous](../../theorems/bihomogeneous-implies-homogeneous.md)). Collapsing $H$ to $o$
retracts the space onto $S^1$, so it does [not have trivial first homology](trivial-first-homology.md)
(hence is [not acyclic](../../theorems/acyclic-implies-trivial-first-homology.md),
[not contractible](../../theorems/contractible-implies-acyclic.md),
[not simply connected](../../theorems/simply-connected-implies-trivial-first-homology.md), and does
[not have a unique path class](../../theorems/nonempty-unique-path-class-implies-simply-connected.md)).
