---
name: 'Countable dispersion in normal $\sigma$-compact spaces bounds dimension'
kind: implication
hypotheses: [normal, sigma-compact, has-countable-dispersion-set]
conclusion: dim-at-most-one
status: lean
lean: TopologyByExample.DispersionNetwork.dimension
lean_proof: >-
  @TopologyByExample.DispersionNetwork.dimension X t h1 h2 h3
---
## Statement

A [normal](../properties/normal.md)
[$\sigma$-compact](../properties/sigma-compact.md) space with a
[countable dispersion set](../properties/has-countable-dispersion-set.md)
has [covering dimension at most one](../properties/dim-at-most-one.md).

## Proof

A dispersion set meets every connected set with at least two points.
A countable set has cardinality less than the continuum, so the
[criterion for compact connected sets](small-set-hitting-continua-dimension.md)
applies. $\blacksquare$
