---
name: 'Lindelöfness from homogeneity and a nontrivial component under countable dispersion'
kind: implication
hypotheses: [locally-lindelof, para-lindelof, has-countable-dispersion-set, homogeneous, ~totally-disconnected]
conclusion: lindelof
status: lean
lean: TopologyByExample.DispersionNetwork.homogeneous
lean_proof: >-
  @TopologyByExample.DispersionNetwork.homogeneous X t h1 h2 h3 h4 h5
---
## Statement

A [homogeneous](../properties/homogeneous.md)
[locally Lindelöf](../properties/locally-lindelof.md)
[para-Lindelöf](../properties/para-lindelof.md) space with a
[countable dispersion set](../properties/has-countable-dispersion-set.md)
is [totally disconnected](../properties/totally-disconnected.md) or
[Lindelöf](../properties/lindelof.md).

## Proof

Suppose one component has at least two points. By homogeneity all
components do. Take a [clopen Lindelöf subspace with totally disconnected
complement](clopen-lindelof-dispersion.md). The complement is a union
of components, so it must be empty. $\blacksquare$
