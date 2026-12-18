---
name: Cantor tree metric amalgam
construction: base
conditions:
  - condition: nonempty
    status: lean
    lean: instance
  - condition: nontrivial
    status: lean
    lean: instance
lean:
  type: TopologyByExample.MetricZFC.Amalgam
  module: TopologyByExample.Spaces.CantorTreeBiconnected
forms:
  subject: the Cantor tree metric amalgam
---
## Definition

Let $M$ be the [Cantor tree biconnected set](../cantor-tree-biconnected-set/index.md)
and $D$ its countable dense core. Use the Polish piece with a closed
discrete set of marked points, called *ports*, from
[the complete metric construction](../complete-metric-biconnected-space/index.md).
The piece projects onto a Cantor set. The port images are dense and
each has just one preimage.

Use all parametrisations of this projection by Cantor sets $Q\subseteq M$
with dense $D$-trace that meet each composant at most once and have
meagre composant saturation. The parametrising homeomorphism must carry
the port images bijectively onto $Q\cap D$. Take continuum many copies
of each parametrised piece. As in the complete metric construction,
normalise the complete piece metrics to have distance one between
distinct ports and to dominate the distance of the images in $M$,
bounded by one. Truncate the piece metrics at one as well. Adjoin any missing labels of $D$ to each piece as
isolated points at unit distance.

Identify equally labelled points across all pieces. Give the resulting
space $X$ the shortest-path metric using the piece distances. Thus the
common copy of $D$ is now closed and discrete.

## Description

This [completely metrizable](completely-metrizable.md),
[nonseparable](separable.md) space is [biconnected](biconnected.md)
and has [no dispersion point](has-dispersion-point.md).
