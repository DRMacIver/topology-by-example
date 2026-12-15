---
name: "Circle-line wedge half-plane with a cluster sequence"
aliases: []
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: "TopologyByExample.CircleLineHalfPlaneCluster.Space"
  module: TopologyByExample.Spaces.CircleLineHalfPlaneClusterSequence
---
## Definition

In $\mathbb{R}^3$, let $H = \{(x, y, 0) : y \ge 0\}$ be the closed upper half-plane in the
$xy$-plane, let $L = \{(0, 0, t) : t \in \mathbb{R}\}$ be the $z$-axis, and for each
$n \in \mathbb{Z}$ let
$$C_n = \left\{(0, y, t) : \left(y + \tfrac{1}{4}\right)^2 + (t - n)^2 = \left(\tfrac{1}{4}\right)^2\right\}$$
be the circle of radius $1/4$ in the $yz$-plane tangent to $L$ at $p_n = (0, 0, n)$. Put
$G_\infty = L \cup \bigcup_{n \in \mathbb{Z}} C_n$ and $E = G_\infty \cup H \subseteq \mathbb{R}^3$
with the Euclidean subspace topology; $G_\infty$ and $H$ meet only at the origin $o = (0, 0, 0)$.
Inside $H$, let $d_n = (0, n + 2, 0)$ for $n \in \mathbb{N}$ and put $D = \{d_n : n \in \mathbb{N}\}$.

The **circle-line wedge half-plane with a cluster sequence** is the set $E$ with the topology
$\tau$ whose open sets are the Euclidean-open subsets $U \subseteq E$ such that whenever
$U \cap D$ is nonempty, $D \setminus U$ is finite. This is a topology: $E$ satisfies the condition
vacuously, finite intersections preserve it because a union of two finite sets is finite, and
arbitrary unions preserve it because any union meeting $D$ has a member meeting $D$.

## Description

The space is [connected by embedded arcs](embedded-arc-connected.md) (hence
[T₁](../../theorems/embedded-arc-connected-implies-t1.md)) and [semiregular](semiregular.md).
Because $D$ carries the cofinite subspace topology, it is [not weak Hausdorff](weak-hausdorff.md)
(hence [not CGWH](../../theorems/cgwh-implies-weak-hausdorff.md),
[not KC](../../theorems/kc-space-implies-weak-hausdorff.md),
[not $k_1$-Hausdorff](../../theorems/k1-hausdorff-implies-kc-space.md),
[not Hausdorff](../../theorems/t2-implies-kc.md), and
[not R₁](../../theorems/r1-t0-implies-t2.md)), [not $k_2$-Hausdorff](k2-hausdorff.md),
[not locally Hausdorff](locally-hausdorff.md), [not sober](sober.md), and
[not homogeneous](homogeneous.md) (hence
[not bihomogeneous](../../theorems/bihomogeneous-implies-homogeneous.md)). Each circle $C_n$ is a
retract of the space via a map collapsing all other circles and $H$ to a point, so the space does
[not have finitely generated homology](finitely-generated-homology.md) (hence is
[not acyclic](../../theorems/acyclic-implies-finitely-generated-homology.md)).
