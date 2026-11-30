---
name: "Irrational slope topology"
aliases: ["Bing's countable connected space"]
cross_ids:
  steen-seebach: [75]
  pi-base: S000067
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: "TopologyByExample.IrrationalSlope"
  module: TopologyByExample.Spaces.IrrationalSlope
forms:
  subject: the irrational slope topology
---
## Definition

Let $X = \{(x, y) \in \mathbb{Q}^2 : y \ge 0\}$ be the set of rational points of the closed upper
half-plane, and let $\theta = \sqrt{3}$. The points $(x, 0)$ form the *axis* of $X$. Each point
$p = (x, y) \in X$ has two *projections*
$$\pi_0(p) = x - \frac{y}{\theta}, \qquad \pi_1(p) = x + \frac{y}{\theta},$$
the points where the lines through $p$ of slopes $\theta$ and $-\theta$ meet the horizontal
line; if $p$ is on the axis, both are $x$. For $\varepsilon > 0$ let
$$N_\varepsilon(p) = \{p\} \cup \{(r, 0) \in X : |r - \pi_i(p)| < \varepsilon \text{ for some } i \in \{0, 1\}\}.$$
A set $U \subseteq X$ is open if for every $p \in U$ there is $\varepsilon > 0$ with
$N_\varepsilon(p) \subseteq U$. These sets form a topology: $X$ is open, unions of open sets are
open, and for an intersection of two open sets one takes the smaller of the two radii, since
$N_\delta(p) \subseteq N_\varepsilon(p)$ for $\delta \le \varepsilon$.

Each $N_\varepsilon(p)$ is open. At $p$ this is clear. A point $q = (r, 0)$ of $N_\varepsilon(p)$
with $|r - \pi_i(p)| < \varepsilon$ has $N_\delta(q) = \{(s, 0) \in X : |s - r| < \delta\}$, which
lies in $N_\varepsilon(p)$ for $\delta = \varepsilon - |r - \pi_i(p)|$, by the triangle inequality.
So the sets $N_\varepsilon(p)$, $\varepsilon > 0$, form a neighbourhood base at $p$.

The definition makes sense for any positive irrational slope $\theta$; the proofs on this page
use only that $\theta$ is positive and irrational.

## Description

The space is countable and [first countable](first-countable.md), hence
[second countable](../../theorems/countable-first-countable-implies-second-countable.md). It is
[Hausdorff](t2.md), because distinct points have distinct projections, $\theta$ being irrational.
It is [connected](connected.md), because
[the closures of any two nonempty open sets meet](results/closures-meet.md), and for the same
reason [not Urysohn](urysohn.md). Being countable and connected, it is
[strongly connected](../../theorems/connected-countable-implies-strongly-connected.md). It is
neither [locally connected](locally-connected.md) nor [semiregular](semiregular.md).
