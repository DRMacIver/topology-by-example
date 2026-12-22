---
name: Compact Cayley network for the countable Boolean group times S₃ with two ends per side
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.Cayley.Compact.Ends.Space (TopologyByExample.Cayley.FiniteSupports × TopologyByExample.Cayley.Triangle) TopologyByExample.Cayley.Compact.Ends.Pair
  module: TopologyByExample.Spaces.CayleyCompactExamples
forms:
  subject: the compact Cayley network for the countable Boolean group times S₃ with two ends per side
---
## Definition

Let $H=(\bigoplus_{\mathbb N} C_2) \times S_3$ and let $F$ be the cyclic group $C_2$ of order two.
Write $G=H\times F$ multiplicatively and give both factors the discrete
topology. Put $B=H^*\times F$, where $H^*$ is the one-point compactification.
Use two disjoint copies of $B$ for the source and target vertices. On each
side the points of $\{\infty\}\times F$ are called the *ends*.

Let $C=\{0,1\}^{\mathbb N}$ with the product topology. Choose an injection
$\ell:G\to C$ and a continuous injection $t:C\times C\to (0,1]$.
For instance, interleave two binary sequences and read them as ternary
digits $0$ and $2$, then rescale the Cantor set into $[1/2,1]$.
In $B\times B\times C$ put
$$
R=\overline{\{(g,h,\ell(g^{-1}h)):g,h\in G\}}.
$$

Use $R\times C$ as the edge set. To each edge $(v,w,s,j)$ assign a copy
of the [rigid square](../rigid-square/index.md) $K$. Identify its left-edge
points $p(t(s,j))$ and $p(0)$ with source vertex $v$ and target vertex $w$,
respectively, where $p(u)=(0,u)$. Give the resulting network the quotient
topology from $R\times C\times K$.

## Description

This [compact](compact.md) [connected](connected.md) [metric](metrizable.md)
space has [homeomorphism group](finite-homeomorphism-group.md) $G$.
