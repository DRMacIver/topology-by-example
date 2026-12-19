---
name: "Cardinal spectrum of arc-connected spaces with countable dispersion sets"
kind: general
concerns:
  properties: [arc-connected, has-countable-dispersion-set, nondegenerate, cardinality-at-most-2-to-c]
status: lean
lean: TopologyByExample.ArcConnectedSpace.spectrum
---
## Statement

The possible cardinalities of nondegenerate arc-connected spaces
with a [countable dispersion set](../properties/has-countable-dispersion-set.md)
are precisely those between $\mathfrak c$ and $2^{\mathfrak c}$ inclusive.

## Proof

Take $\lambda=\aleph_0$ in the
[general cardinal spectrum](arc-dispersion-spectrum.md).
There are $\mathfrak c$ sequences of natural numbers, by considering
binary sequences for the lower bound and graphs in
$\mathbb N\times\mathbb N$ for the upper bound. $\blacksquare$
