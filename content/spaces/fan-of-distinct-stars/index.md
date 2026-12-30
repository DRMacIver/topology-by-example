---
name: The compactified fan of stars of distinct sizes
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.DistinctStarFan.Space
  module: TopologyByExample.Spaces.DistinctStarActions
forms:
  subject: the compactified fan of stars of distinct sizes
---
## Definition

Start with the [one-point compactification of the sequential fan](../opc-sequential-fan/index.md)
$B$. Retain its vertex $v$ and its point at infinity. Number the
isolated points $(m,n)$ by
$$
k(m,n)=
\begin{cases}
 n^2+m&\text{if }m<n,\\
 m^2+m+n&\text{if }n\le m.
\end{cases}
$$
Let $D_0=\mathbb R$ and $D_{k+1}=\mathcal P(D_k)$, each with the
discrete topology. Replace point number $k$ by the compact star
$$
S_k=\alpha\bigl(D_k\times(0,1]\bigr),
$$
where $\alpha$ is [one-point compactification](../../operators/one-point-compactification.md).
The sets $\{d\}\times(0,1]$ are its rays and the added point of
each star is its centre.

Write $X$ for the resulting set and $\pi$ for the map collapsing each star to its index in $B$
and fixing $v$ and $\infty$. A set is open if it is relatively
open in every star and, at either retained point it contains, it
includes the inverse image of some neighbourhood in $B$ of that
point.

## Description

This is a [compact](compact.md) [KC](kc-space.md)
[Fréchet–Urysohn](frechet-urysohn.md) space in which
[$v$ and $\infty$ cannot be separated](t2.md).
Each star is a connected component distinguished by its cardinality.
The exchanges behind the
[failure of composition on the original fan](../opc-sequential-fan/compact-open-homeo-group.md)
are therefore impossible here. In fact
[composition and inversion are continuous](compact-open-homeo-group.md).
