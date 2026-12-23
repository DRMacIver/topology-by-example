---
name: Cantor tree biconnected set
construction: base
conditions:
  - condition: nonempty
    status: lean
    lean: instance
  - condition: nontrivial
    status: lean
    lean: instance
lean:
  type: TopologyByExample.MetricZFC.Planar
  module: TopologyByExample.Spaces.CantorTreeBiconnected
forms:
  subject: the Cantor tree biconnected set
---
## Definition

Use the planar bucket-handle continuum $K$ of
[Miller's construction](../miller-biconnected-set/index.md), with central strip
$C\times(-1,1)$ for the middle-thirds Cantor set $C$. A *composant* of a
point is the union of all proper subcontinua containing it. In $K$ these
form a partition into dense meagre sets.

Choose a countable dense set $D$ meeting each composant at most once.
The choice is made together with a countable tree of compact subsets of
the strip. A point of $D$ on one of these sets is called a *pin*.
Each node is a copy of $C\times C$ over the first coordinate, and the
pin longitudes are dense in $C$. Siblings intersect only at pins. At depth $n>0$ require vertical
diameters at most $2^{-n}$.
Children can be chosen arbitrarily thin in the vertical direction,
retaining any finite set of pins and avoiding finitely many others.
Nested sequences with vertical diameters tending to zero give graphs
of continuous functions.

For each $d\in D$ prepare a Cantor set $Q_d$ containing $d$ with dense
$D$-trace. Require their union to meet each composant at most once,
to have meagre composant saturation, and to miss the root off $D$.

In $\mathfrak c$ stages consider all binary colourings of $D$ and all
nonconstant binary colourings of $D$ with finitely many points removed.
At each stage choose a common limit $r$ of the two colour classes of
the latter colouring, allowing a point of one class in the closure of
the other. Choose it outside the deleted set. Unless in $D$, it must
avoid all previously used composants, including those of the prepared
sets, and all earlier curves.

Fix also a countable base of nonempty open sets for $K$. There are
$\mathfrak c$ pairs $(U,(W_n)_{n\in\mathbb N})$ consisting of a set $U$ in
this base and a sequence of dense open subsets $W_n$ of $K$. Consider all
of them in the same $\mathfrak c$ stages. After $r$, each stage chooses a
*category point* $b\in U\cap\bigcap_{n}W_n$ for its pair. It lies outside
the root and outside all previously used composants, including that of $r$
and those of the prepared sets. Later stages avoid its composant in turn.
Such a point [always exists](baire.md).

For the colouring of all of $D$, choose two ordered branch graphs over
a common Cantor interval with dense pin longitudes, all their pins of
one colour. Extend across the gaps and join the ends outside the Cantor
set to form a simple closed curve separating $K$ which meets $K$ only in
the root. Avoid every noncore limit chosen so far. The
[construction of these choices](biconnected.md) uses only ZFC.

Give the following set the subspace topology from the plane.
$$M=\bigcup_{d\in D}Q_d\ \cup\ \{r_\alpha:\alpha<\mathfrak c\}
\ \cup\ \{b_\alpha:\alpha<\mathfrak c\}.$$

## Description

The space is [separable](separable.md), [metrizable](metrizable.md)
and [biconnected](biconnected.md), with [no dispersion point](has-dispersion-point.md).
The category points make it a [Baire space](baire.md).
It admits [no compatible complete metric](completely-metrizable.md).
The [complete metric amalgam](../cantor-tree-metric-amalgam/index.md)
uses its Cantor subsets to detect separations.
