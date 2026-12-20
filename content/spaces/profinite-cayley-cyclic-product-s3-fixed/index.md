---
name: Cayley network for a product of cyclic groups times S₃ with extra vertices
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.Cayley.Compact.Profinite.Space (TopologyByExample.Cayley.Compact.Profinite.CyclicProduct × TopologyByExample.Cayley.Compact.Profinite.DiscreteTriangle) 1
  module: TopologyByExample.Spaces.CayleyProfiniteExamples
forms:
  subject: the Cayley network for a product of cyclic groups times S₃ with extra vertices
---
## Definition

Let $G=(\prod_{m=2}^{\infty} C_m) \times S_3$, where $C_m$ denotes the cyclic group of order $m$.
Write $G$ multiplicatively and give it the product of the discrete
topologies on the finite groups.
Put $B=G\sqcup\{o\}$, adjoining an isolated point. Use the tag
$\tau(o)=1$ and set $\tau(g)=0$ for $g\in G$.
Take two disjoint copies of $B$ for the source and target vertices.

Let $C=\{0,1\}^{\mathbb N}$ with its product topology. For each $x,y\in B$
and $j\in C$ put an edge $(x,y,j)$ from source $x$ to target $y$.
Its label is
$$
  (\tau(x),\tau(y),d(x,y),j),
  \qquad d(x,y)=\begin{cases}
    x^{-1}y & x,y\in G,\\
    1 & \text{otherwise}.
  \end{cases}
$$
Choose a continuous injection $t$ of the label space into $(0,1]$.
For instance, its countable clopen base gives an embedding into $C$,
and the usual ternary Cantor set can be rescaled into $[1/2,1]$.

Use a copy of the [rigid square](../rigid-square/index.md) $K$ for
each edge. In that copy identify $p(t(\lambda))$ with the source
and $p(0)$ with the target, where $\lambda$ is the label and
$p(u)=(0,u)$ on the left edge of the square. Give the network the
quotient topology from $B\times B\times C\times K$.

## Description

This [compact](compact.md) [connected](connected.md) [metric](metrizable.md)
space has [homeomorphism group](finite-homeomorphism-group.md) $G$.
