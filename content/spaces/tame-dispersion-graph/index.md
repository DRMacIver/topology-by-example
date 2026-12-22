---
name: 'Tame dispersion graph'
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.TameDispersionGraph.Space
  module: TopologyByExample.Spaces.TameDispersionGraph
forms:
  subject: 'the tame dispersion graph'
---
## Definition

Let $E$ be the transfinite sequence-split modification of [Erdős space](../erdos-space/index.md), which is a regular, Lindelöf, separable, totally separated, sequentially discrete space admitting a proper continuous surjection $\pi \colon E \to \mathfrak{E}$ onto Erdős space. Adjoin a single point $\infty$ to $E$ and declare a subset containing $\infty$ to be open if its preimage under $\pi$ omits a locally finite family of closed $\ell^2$-balls in $\mathfrak{E}$ whose radii are summable and admit a uniform radial fattening factor $r > 1$ remaining locally finite. Let $M$ be the wedge of two copies of $E \cup \{\infty\}$ identified at a fixed point of $E$, with endpoints $p, q$ given by the two copies of $\infty$ and midpoint $m$.

Set $G_0 = M$. Given $G_n$, choose a countable dense subset $S_n \subseteq G_n$, and form $G_{n+1}$ by attaching countably many disjoint copies of $M$ to every ordered pair of distinct points of $S_n$ (identifying $p$ with the first vertex and $q$ with the second), with the tube topology in which a basic neighbourhood of a vertex $x \in G_n$ over an open $U \ni x$ contains all edges with both endpoints in $U$ and uniform endpoint neighbourhoods on edges with one endpoint in $U$. The **tame dispersion graph** is the union $X = \bigcup_{n < \omega} G_n$ with the final topology induced by the inclusions $G_n \hookrightarrow X$.

## Description

The space $X$ is [T₁](t1.md), [regular](regular.md), [Lindelöf](lindelof.md), [separable](separable.md), [connected](connected.md), [locally connected](locally-connected.md), [sequentially discrete](sequentially-discrete.md), has a [countable dispersion set](has-countable-dispersion-set.md), is [not of second category](second-category.md), and [contains $\beta\mathbb{N}$](contains-beta-nat.md).
