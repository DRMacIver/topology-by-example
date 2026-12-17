---
name: "Butterfly space"
aliases: [bow-tie space]
cross_ids:
  pi-base: S000143
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: "TopologyByExample.Butterfly"
  module: TopologyByExample.Spaces.ButterflySpace
references:
  - {source: engelking, locator: "Exercise 3.1.I, p. 136", note: "a variant, with the bow-ties bounded by circles tangent to the axis; perfectly normal, with a countable network"}
forms:
  subject: the butterfly space
---
## Definition

Let $H = \{(x, y) \in \mathbb{R}^2 : y > 0\}$ be the open upper half-plane and
$L = \{(x, 0) : x \in \mathbb{R}\}$ the $x$-axis. For $x \in \mathbb{R}$ and $\varepsilon > 0$ let
$$W_\varepsilon(x) = \{(a, b) \in H \cup L : |a - x| < \varepsilon,\ b < \varepsilon |a - x|\}$$
and $B_\varepsilon(x) = \{(x, 0)\} \cup W_\varepsilon(x)$. The set $W_\varepsilon(x)$ consists of
two open triangles meeting at $(x, 0)$, one on each side of the vertical line through $(x, 0)$,
together with the points $(a, 0)$, $0 < |a - x| < \varepsilon$, of their sides on the axis; the
vertex $(x, 0)$ is not in $W_\varepsilon(x)$, since $b < \varepsilon \cdot 0$ fails. The set
$B_\varepsilon(x)$ is the *bow-tie* of size $\varepsilon$ at $(x, 0)$. For fixed $x$ the bow-ties
increase with $\varepsilon$.

The **butterfly space** is the closed upper half-plane $X = H \cup L$ with the topology in which a
set $U \subseteq X$ is open if

- each point $p \in U \cap H$ is the centre of a Euclidean open disc contained in $U$, and
- for each point $(x, 0) \in U$ there is an $\varepsilon > 0$ with $B_\varepsilon(x) \subseteq U$.

These sets form a topology: the conditions are preserved by unions, and by intersections of two
sets, since the discs centred at a point, and the bow-ties at a point, increase with their size.

Each set $W_\varepsilon(x)$ is open. A point of $W_\varepsilon(x) \cap H$ has a Euclidean
neighbourhood in it, the defining inequalities being strict. A point $(a, 0)$ of
$W_\varepsilon(x)$ has $0 < d < \varepsilon$, where $d = |a - x|$; put
$\delta = \min(\varepsilon - d, d/2, \varepsilon/2)$. If $(c, e) \in W_\delta(a)$, then
$|c - x| \le |c - a| + d < \delta + d \le \varepsilon$, and $|c - x| \ge d - |c - a| > d/2$, so
$e < \delta |c - a| < \delta^2 \le \varepsilon d / 4 < \varepsilon |c - x|$. So
$B_\delta(a) \subseteq W_\varepsilon(x)$. Hence $B_\varepsilon(x)$ is open too, and the bow-ties
$B_\varepsilon(x)$, $\varepsilon > 0$, form a neighbourhood base at $(x, 0)$, while a point of $H$
has its Euclidean neighbourhoods.

Equivalently, the sets $N_\varepsilon(x)$ of the points $q$ of $B_\varepsilon(x)$ at Euclidean
distance less than $\varepsilon$ from $(x, 0)$ form a neighbourhood base at $(x, 0)$ for the same
topology: $N_\varepsilon(x) \subseteq B_\varepsilon(x)$, and $B_\delta(x) \subseteq
N_\varepsilon(x)$ when $\delta \le \min(1, \varepsilon/2)$, since a point $(a, b)$ of
$B_\delta(x)$ lies in $B_\varepsilon(x)$ and has $|a - x| < \delta$ and
$0 \le b < \delta^2 \le \delta$, so its distance from $(x, 0)$ is less than
$2\delta \le \varepsilon$.

## Description

The butterfly space is a [perfectly normal](../../properties/perfectly-normal.md) space that is not
metrizable. It is [regular](regular.md) and [hereditarily Lindelöf](hereditarily-lindelof.md), which
together give perfect normality, since
[regular hereditarily Lindelöf spaces are perfectly normal](../../theorems/regular-hereditarily-lindelof-implies-perfectly-normal.md).
It is [separable](separable.md) and [first countable](first-countable.md) but
[not second countable](second-countable.md), and so not metrizable, since
[separable metrizable spaces are second countable](../../theorems/separable-metrizable-implies-second-countable.md).

The space is glued from two Euclidean pieces: the open half-plane is
[an open subspace with its Euclidean topology](results/open-half-plane-euclidean.md), and the axis
[a closed subspace homeomorphic to the real line](results/axis-real-line.md). The whole topology
[is finer than the Euclidean one](results/finer-than-euclidean.md), so the space is
[submetrizable](submetrizable.md). It is [σ-compact](sigma-compact.md) and a
[Baire space](baire.md). Since [the bow-ties are path connected](results/bow-ties-path-connected.md),
it is [path connected](path-connected.md) and
[locally injectively path connected](locally-injectively-path-connected.md). But
[the origin $(0, 0)$ has no compact neighbourhood](weakly-locally-compact.md), so the space is not
weakly locally compact.
