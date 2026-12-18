---
name: Everywhere doubled line
aliases: [line with every point doubled]
cross_ids:
  pi-base: S000086
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: "TopologyByExample.EverywhereDoubledLine"
  module: TopologyByExample.Spaces.EverywhereDoubledLine
forms:
  subject: the everywhere doubled line
---
## Definition

The **everywhere doubled line** is the set $X = \mathbb{R} \times \{0, 1\}$, the union of the
*lower line* $A = \mathbb{R} \times \{0\}$ and the *upper line* $B = \mathbb{R} \times \{1\}$, in
which a set $U$ is open when $U \cap A$ is open in $A$, a copy of the real line, and, for every point
$(x, 1) \in U$, there is $\varepsilon > 0$ with $(t, 0) \in U$ whenever $0 < |t - x| < \varepsilon$.
So the sets
$$\{(x, i)\} \cup \{(t, 0) : 0 < |t - x| < \varepsilon\}, \qquad \varepsilon > 0,$$
form a neighbourhood base at a point $(x, i)$, upper or lower.

For a point $q = (x, i)$ let $\varphi_q : \mathbb{R} \to X$ send $x$ to $q$ and every $t \ne x$ to
$(t, 0)$. A set $U$ is open exactly when $\varphi_q^{-1}(U)$ is open in $\mathbb{R}$ for every point
$q$: for $q$ in the lower line this says that $U \cap A$ is open, and for $q = (x, 1) \in U$ it says
that $U$ contains a punctured interval of the lower line about $x$.

## Description

[Each map $\varphi_q$ is a homeomorphism of the real line onto an open subset of $X$](results/locally-homeomorphic-to-the-line.md), so every point has an open neighbourhood homeomorphic to the real line. The space is [T₁](t1.md), [first countable](first-countable.md), [locally compact](locally-compact.md), [separable](separable.md), [path connected](path-connected.md), and [locally injectively path connected](locally-injectively-path-connected.md) (hence [locally path connected](../../theorems/locally-injectively-path-connected-implies-locally-path-connected.md)), with [cardinality continuum](cardinality-c.md), yet it is [not injectively path connected](injectively-path-connected.md) and [not countably metacompact](countably-metacompact.md). The points $(0, 0)$ and $(0, 1)$ have the same punctured neighbourhoods, so by the theorem on [points with the same punctured neighbourhoods](../../theorems/twin-points.md) and [its consequences](../../theorems/closure-neighbourhood-regular-open.md) the two have no disjoint neighbourhoods, and the space is [not semiregular](semiregular.md). The upper line is [a closed discrete set of cardinality $\mathfrak{c}$](closed-discrete-continuum.md), and the closure of every open set containing $(0, 0)$ contains infinitely many of its points, so the space is [not locally relatively compact](locally-relatively-compact.md). The first coordinate is an unbounded continuous real function, so the space is [not pseudocompact](pseudocompact.md).
