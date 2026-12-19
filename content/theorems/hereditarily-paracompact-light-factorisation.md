---
name: Light factorisation under hereditary paracompactness and countable dispersion
kind: general
concerns:
  properties: [compact, t2, t1, hereditarily-paracompact, has-countable-dispersion-set, totally-disconnected]
status: lean
lean: TopologyByExample.MonotoneLight.factorization_of_dispersion
---
## Statement

Let $A$ be [compact](../properties/compact.md) and [Hausdorff](../properties/t2.md).
Let $X$ be a [hereditarily paracompact](../properties/hereditarily-paracompact.md)
[$T_1$](../properties/t1.md) space with a
[countable dispersion set](../properties/has-countable-dispersion-set.md).
Every continuous map $f:A\to X$ factors as
$A\xrightarrow{p}Y\xrightarrow{q}X$ through a compact Hausdorff space.
Here $p$ is a continuous surjection with connected fibres and $q$ is
continuous with [totally disconnected](../properties/totally-disconnected.md) fibres.

## Proof

Consider the compact subsets of $A$ with the Vietoris topology. Its
subbasic open sets prescribe either containment in an open set or
nonempty intersection with an open set. Let $\mathcal D$ consist of the
connected compact sets on which $f$ is constant.

Take $H$ in the closure of $\mathcal D$. It is connected. Otherwise,
its two nonempty closed pieces in a separation would have disjoint open
neighbourhoods. A member of $\mathcal D$ meeting both neighbourhoods
and lying in their union would be disconnected.

Any two open subsets of $X$ meeting $f(H)$ intersect. Indeed, some
member of $\mathcal D$ meets both inverse images and has constant image.
Thus $f(H)$ is [countable](pairwise-contact-countable-dispersion.md).
The fibres of $f$ over these points are closed in $A$, so
[Sierpiński's theorem](sierpinski-theorem.md) gives $H\in\mathcal D$.

Identify points of $A$ in the same connected component of a fibre of
$f$. This relates $a$ and $b$ exactly when some $H\in\mathcal D$ contains
both. Membership is a closed relation between points and compact sets,
since a point and a compact set missing it have disjoint open
neighbourhoods. Thus the triples $(a,b,H)$ satisfying these
conditions form a closed set. The Vietoris space of compact subsets of
a compact Hausdorff space is compact, so projection gives a closed
equivalence relation on $A$.

The quotient $Y$ is therefore compact Hausdorff. Its quotient map $p$
has connected fibres. As in the
[monotone–light factorisation](monotone-light-factorisation.md), $p$ is
closed and pulls connected sets back to connected sets. A nonempty connected
subset of a fibre of the induced map $q$ therefore pulls back to a
single component of a fibre of $f$, so contains at most one point.
$\blacksquare$
