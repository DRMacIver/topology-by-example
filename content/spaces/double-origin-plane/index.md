---
name: Double origin plane
aliases: [double origin topology]
cross_ids:
  steen-seebach: [74]
  pi-base: S000066
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: "TopologyByExample.DoubleOriginPlane"
  module: TopologyByExample.Spaces.DoubleOriginPlane
forms:
  subject: the double origin plane
---
## Definition

Let $X = \mathbb{R}^2 \cup \{0^*\}$ be the plane together with a new point $0^*$, and write $0$ for
the origin of the plane. Write $H^+ = \{(x, y) : y > 0\}$ and $H^- = \{(x, y) : y < 0\}$ for the
open half-planes and $B(r)$ for the open disc of radius $r$ about $0$. The **double origin plane**
is $X$ with the following neighbourhoods. A point $z \ne 0$ of the plane has its usual
neighbourhoods in $\mathbb{R}^2 \setminus \{0\}$; the sets $V_r = \{0\} \cup (B(r) \cap H^+)$,
$r > 0$, form a neighbourhood base at $0$; and the sets $V_r^* = \{0^*\} \cup (B(r) \cap H^-)$ form
one at $0^*$. Each basic set is a neighbourhood of each of its points, so these are the
neighbourhoods of a topology.

Write $\pi : X \to \mathbb{R}^2$ for the map that is the identity on the plane and sends $0^*$ to
$0$. It is continuous, and on $X \setminus \{0, 0^*\}$ it is a homeomorphism onto the open set
$\mathbb{R}^2 \setminus \{0\}$.

## Description

The two origins are separated by the open sets $\{0\} \cup H^+$ and $\{0^*\} \cup H^-$, and the
space is [Hausdorff](t2.md). But
[the closures of any neighbourhoods of the two origins meet](results/closures-of-neighbourhoods-meet.md),
on the $x$-axis near $0$, so it is [not Urysohn](urysohn.md). It is
[second countable](second-countable.md), [σ-compact](sigma-compact.md),
[path connected](path-connected.md), [locally injectively path connected](locally-injectively-path-connected.md) and
[semiregular](semiregular.md), and the first coordinate of $\pi$ is an unbounded continuous real function, so the space is
[not pseudocompact](pseudocompact.md).
