---
name: Circle
aliases: ['$S^1$', unit circle, one-dimensional sphere]
cross_ids:
  pi-base: S000170
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: TopologyByExample.Circle.nonempty}
  - {condition: nontrivial, status: lean, lean: TopologyByExample.Circle.nontrivial}
lean:
  type: Circle
  module: TopologyByExample.Spaces.Circle
forms:
  subject: the circle
---
## Definition

The **circle** is the set
$$S^1 = \{z \in \mathbb{C} : |z| = 1\}$$
of complex numbers of modulus one, with the topology of the metric
$d(z, w) = |z - w|$ inherited from the plane $\mathbb{C} = \mathbb{R}^2$. Every
point of $S^1$ is $e^{it}$ for some real $t$, and $e^{is} = e^{it}$ exactly when
$s - t$ is an integer multiple of $2\pi$. The *antipode* of $z$ is $-z$.

The open arcs about a point form a base of neighbourhoods at it. Indeed
$|e^{it} - e^{i\theta}| = 2\,|\sin((t - \theta)/2)|$, and each point of $S^1$ is
$e^{it}$ for some $t$ with $|t - \theta| \le \pi$, for which the distance is
$2 \sin(|t - \theta|/2)$, a strictly increasing function of $|t - \theta|$ on
$[0, \pi]$. So for $0 < \delta \le \pi$ the points of $S^1$ at distance less than
$2 \sin(\delta / 2)$ from $e^{i\theta}$ form the open arc
$\{e^{it} : |t - \theta| < \delta\}$. Every ball about $e^{i\theta}$ contains such
a ball, and so such an arc.

## Description

The circle is [compact](compact.md) and [metrizable](metrizable.md),
[injectively path connected](injectively-path-connected.md) and
[locally injectively path connected](locally-injectively-path-connected.md), like the
[unit interval](../unit-interval/index.md). What separates the two is finer
structure. A loop in the circle can wind around it, and the number of turns
classifies loops up to homotopy:
[the fundamental group of the circle is the group of integers](results/fundamental-group.md).
The circle is the
[one-point compactification of the real line](results/one-point-compactification.md),
yet it is homeomorphic to no subspace of the line: every continuous real function
on it [agrees at some pair of antipodal points](results/antipodal-points.md), so
[no continuous map from it to the line is injective](results/no-injection-into-line.md).
[Removing two points disconnects it](results/two-points-disconnect.md), while
[removing two points from the sphere leaves it connected](../sphere/results/two-points-connected.md),
so [the circle is not homeomorphic to the sphere](../sphere/results/not-homeomorphic-to-circle.md).

Being [infinite](finite.md) and connected, the circle is not totally disconnected:
a connected, totally disconnected space is
[discrete](../../theorems/connected-totally-disconnected-implies-discrete.md), and
[compact discrete spaces are finite](../../theorems/discrete-compact-implies-finite.md).
