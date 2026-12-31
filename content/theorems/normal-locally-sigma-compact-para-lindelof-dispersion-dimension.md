---
name: 'Countable dispersion bounds dimension in normal locally $\sigma$-compact para-Lindelöf spaces'
kind: implication
hypotheses: [normal, has-countable-dispersion-set, locally-sigma-compact, para-lindelof]
conclusion: dim-at-most-one
status: lean
lean: TopologyByExample.DispersionNetwork.local_dimension
lean_proof: >-
  @TopologyByExample.DispersionNetwork.local_dimension X t h1 h2 h3 h4
---
## Statement

A [normal](../properties/normal.md)
[locally $\sigma$-compact](../properties/locally-sigma-compact.md)
[para-Lindelöf](../properties/para-lindelof.md) space with a
[countable dispersion set](../properties/has-countable-dispersion-set.md)
has [covering dimension at most one](../properties/dim-at-most-one.md).

## Proof

The space is [locally Lindelöf](locally-sigma-compact-implies-locally-lindelof.md),
so take a [partition into clopen Lindelöf sets](locally-lindelof-para-lindelof-clopen-partition.md).
Each piece is closed, hence normal and locally $\sigma$-compact, so
[$\sigma$-compact](locally-sigma-compact-lindelof-implies-sigma-compact.md).
It inherits countable dispersion by intersection. Apply the
[$\sigma$-compact case](normal-sigma-compact-countable-dispersion-dimension.md)
on each piece and [combine the bounds](clopen-partition-covering-dimension.md).
$\blacksquare$
