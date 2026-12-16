---
name: Pseudo-arc square minus a punctured line
construction: base
lean:
  type: TopologyByExample.PseudoArcSquares.Slit
  module: TopologyByExample.Spaces.PseudoArcSquares
forms:
  subject: the pseudo-arc square minus a punctured line
---
## Definition

Let $P$ be the plane [pseudo-arc](../pseudo-arc/index.md) and let
$a=(0,0)\in P$. From $P^2$ remove the horizontal copy of $P$ at height
$a$ except for the point $(a,a)$. Give the remaining set
$$
X=\bigl(P\times(P\setminus\{a\})\bigr)\cup\{(a,a)\}
$$
the subspace topology from $P^2$.

## Description

The single vertical line $\{a\}\times P$ meets every remaining horizontal
line, making $X$ [connected](connected.md). It has
[no countable dispersion set](has-countable-dispersion-set.md),
although [every path is constant](totally-path-disconnected.md).

Both $X$ and the [punctured pseudo-arc square](../punctured-pseudo-arc-square/index.md)
are [completely metrizable](completely-metrizable.md) and
[σ-compact](sigma-compact.md). The punctured square is
[locally compact](../punctured-pseudo-arc-square/locally-compact.md),
whereas $(a,a)$ has [no compact neighbourhood](weakly-locally-compact.md) in $X$.
