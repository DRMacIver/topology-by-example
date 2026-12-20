---
name: Dimension at most one from a neighbourhood base of components of height strips
kind: general
concerns: {properties: [metrizable, second-countable, locally-connected, zero-dimensional, dim-at-most-one]}
status: lean
lean: TopologyByExample.DendriteTheory.dimAtMostOne_of_level_basis
---
## Statement

Let $X$ be a [second countable](../properties/second-countable.md)
[locally connected](../properties/locally-connected.md) metric space
and $h:X\to\mathbb R$ continuous. Suppose that for every $x\in X$ and
every open neighbourhood $U$ of $x$ there is an $\varepsilon>0$ for
which the component of $x$ in
$\{y:|h(y)-h(x)|<\varepsilon\}$ lies in $U$.
Then $X$ has [covering dimension at most one](../properties/dim-at-most-one.md).

## Proof

Split $X$ into the points of rational height and those of irrational
height. In either part, given $x,U$, take a smaller open interval around
$h(x)$ inside the prescribed strip of heights, with endpoints of the
opposite kind. Its inverse image has clopen trace in this part. The
component of $x$ in the inverse image is open in $X$ by local connectedness
and closed in the inverse image. Its trace is therefore a clopen
neighbourhood of $x$ contained in $U$. Both parts have clopen bases,
so the [dimension bound for two zero-dimensional sets](dimension-two-zero-dimensional-parts.md)
applies. $\blacksquare$
