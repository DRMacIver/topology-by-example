---
name: "The unique-limit path spectrum for countable dispersion consists of the continuum"
kind: general
concerns:
  properties: [path-connected, unique-sequential-limits, has-countable-dispersion-set, cardinality-c, nondegenerate]
status: lean
lean: TopologyByExample.ArcSize.countable_path_spectrum
---
## Statement

Among nondegenerate path-connected spaces with unique sequential limits
and a [countable dispersion set](../properties/has-countable-dispersion-set.md)
the only possible cardinality is
$\mathfrak c$, and this cardinality occurs.

## Proof

The [path spectrum](dispersion-path-spectrum.md) for
$\lambda=\aleph_0$ runs from $\mathfrak c$ to $\aleph_0^{\aleph_0}$.
The endpoints agree, since binary sequences already give $\mathfrak c$
possibilities and every sequence of natural numbers has a graph in
$\mathbb N\times\mathbb N$. $\blacksquare$
