---
name: The Bernstein subset of the meagre Peng–Wu vector space
aliases: []
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.PengWuBernstein.Space
  module: TopologyByExample.Spaces.PengWuBernstein
references:
  - {source: peng-wu-2018-lindelof-group, locator: "Definitions 2–8 and 10–11, pp. 218–220 and 226"}
forms:
  subject: the Bernstein subset of the meagre Peng–Wu vector space
---
## Definition

Let $M = V \times \mathbb{R}^{\mathbb{N}} \times c_{00}$ be the
[meagre Peng–Wu vector space](../peng-wu-meagre-vector-space/index.md). Enumerate all pairs
$(F, \alpha)$, where $F \subseteq M$ is a closed subset of cardinality $\mathfrak{c}$ and
$\alpha < \omega_1$, by ordinals $\gamma < \mathfrak{c}$. By transfinite recursion of length
$\mathfrak{c}$, pick two distinct points $x_\gamma, y_\gamma \in F_\gamma$ outside
$\{x_\delta, y_\delta : \delta < \gamma\}$ at each step $\gamma$, and define
$$
X = \{x_\gamma : \gamma < \mathfrak{c}\} \subseteq M
$$
with the subspace topology. Thus $X$ meets every closed subset of $M$ of cardinality $\mathfrak{c}$
in at least $\aleph_1$ points and omits at least one point of every such closed set.

## Description

Because $M$ is [completely regular](completely-regular.md), [$T_0$](t0.md),
[hereditarily Lindelöf](hereditarily-lindelof.md), and [Fréchet–Urysohn](frechet-urysohn.md), the
subspace $X$ inherits all of these properties. Every nonempty open subset of $M$ has cardinality
$\mathfrak{c}$ and therefore meets $X$ densely; hence $X$ is [meagre](second-category.md),
[not separable](separable.md), [not first countable](first-countable.md), and of
[cardinality continuum](cardinality-c.md). Because $X$ misses a point of every closed continuum-sized
subset of $M$, it is [totally path disconnected](totally-path-disconnected.md),
[not $\sigma$-compact](sigma-compact.md), and has
[no countable dispersion set](has-countable-dispersion-set.md). On the other hand, every separating
closed hypersurface in an open convex box of $M$ has cardinality $\mathfrak{c}$ and therefore meets
$X$, making $X$ both [connected](connected.md) and [locally connected](locally-connected.md).
