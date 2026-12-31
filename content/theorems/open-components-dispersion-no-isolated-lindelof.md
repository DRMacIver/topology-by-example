---
name: 'Lindelöfness under countable dispersion with open components and no isolated points'
kind: implication
hypotheses: [locally-lindelof, para-lindelof, has-countable-dispersion-set, open-components, ~has-isolated-point]
conclusion: lindelof
status: lean
lean: TopologyByExample.DispersionNetwork.no_isolated
lean_proof: >-
  @TopologyByExample.DispersionNetwork.no_isolated X t h1 h2 h3 h4 h5
---
## Statement

A [locally Lindelöf](../properties/locally-lindelof.md)
[para-Lindelöf](../properties/para-lindelof.md) space with a
[countable dispersion set](../properties/has-countable-dispersion-set.md),
[open components](../properties/open-components.md) and
[no isolated points](../properties/has-isolated-point.md)
is [Lindelöf](../properties/lindelof.md).

## Proof

A clopen singleton would be an isolated point.
Apply the [criterion for countably many clopen singletons](open-components-clopen-singletons-lindelof.md).
$\blacksquare$
