---
name: Circle with two origins
aliases: [circle with a doubled point, 'circle with two points at $1$']
cross_ids:
  pi-base: S000209
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.CircleTwoOrigins
  module: TopologyByExample.Spaces.CircleTwoOrigins
forms:
  subject: the circle with two origins
---
## Definition

Let $S^1 = \{z \in \mathbb{C} : |z| = 1\}$ be the [circle](../circle/index.md). Take two copies
$S^1 \times \{0\}$ and $S^1 \times \{1\}$, give their union $S^1 \times \{0, 1\}$ the topology of the
disjoint sum, and identify $(z, 0)$ with $(z, 1)$ whenever $z \ne 1$. The **circle with two
origins** $X$ is the quotient space. Write $[z, k]$ for the class of $(z, k)$. A point $z \ne 1$ of
the circle gives a single point $z = [z, 0] = [z, 1]$ of $X$; the point $1$ gives the two points
$a = [1, 0]$ and $b = [1, 1]$, the *origins*. So $X$ is the circle with the point $1$ doubled.

For $k \in \{0, 1\}$ write $\varphi_k(z) = [z, k]$. A set $U \subseteq X$ is open exactly when
$\varphi_0^{-1}(U)$ and $\varphi_1^{-1}(U)$ are open in $S^1$. Equivalently, the points $z \ne 1$
have their usual neighbourhoods in $S^1$, and the sets
$$\{a\} \cup \{e^{it} : 0 < |t| < \varepsilon\}, \qquad \{b\} \cup \{e^{it} : 0 < |t| < \varepsilon\},
\qquad 0 < \varepsilon < \pi,$$
form neighbourhood bases at $a$ and at $b$: these are exactly the conditions for both preimages to
be open.

## Description

Away from the origins the space is the circle, and each origin has the neighbourhoods that $1$ has in
the circle. Yet [every neighbourhood of $a$ meets every neighbourhood of $b$](results/neighbourhoods-of-origins-meet.md),
so the space is [T₁](t1.md) but not Hausdorff. It is the
[one-point compactification of the line with two origins](results/one-point-compactification.md),
and it is [compact](compact.md), [second countable](second-countable.md),
[injectively path connected](injectively-path-connected.md) and [locally injectively path connected](locally-injectively-path-connected.md). It is
[not semiregular](semiregular.md), and
[not strongly connected](strongly-connected.md): the real part of the coordinate is a nonconstant
continuous real function.
