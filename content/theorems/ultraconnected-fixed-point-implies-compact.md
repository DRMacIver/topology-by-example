---
name: Compactness from the fixed-point property in ultraconnected spaces
kind: implication
hypotheses: [ultraconnected, fixed-point-property]
conclusion: compact
status: lean
lean: TopologyByExample.UltraconnectedSpace.compact_of_fixedPointProperty
---
## Statement

An [ultraconnected space](../properties/ultraconnected.md)
with the [fixed-point property](../properties/fixed-point-property.md)
is [compact](../properties/compact.md).

## Proof

Let $x\le y$ mean $y\in\overline{\{x\}}$. Ultraconnectedness gives
a common upper bound for any two points. We show there is a point
above every point. Any open set containing such a point covers
the entire space.

Suppose there is no such point. Well-order the space and construct
$p_i$ successively, with the points themselves as indices. At step
$i$ choose an upper bound for $i$ and all earlier $p_j$ if one
exists, and otherwise put $p_i=i$. Always $i\le p_i$.

For each $x$ take the first index $i(x)$ for which $p_{i(x)}$ is
not below $x$. This exists since the $p_i$ have no common upper
bound. At this step an upper bound was available, since any common
upper bound of $i(x)$ and $x$ lies above all earlier choices. In
particular $p_j\le p_{i(x)}$ for every earlier $j$.

The map $f(x)=p_{i(x)}$ has no fixed point. It is continuous, since
$x$ belongs to the open set $X\setminus\overline{\{f(x)\}}$ and for
each $y$ in that set the index $i(y)$ comes no later than $i(x)$.
Thus $f(y)\le f(x)$, so this neighbourhood maps inside every open
neighbourhood of $f(x)$. This contradicts the fixed-point property.
$\blacksquare$
