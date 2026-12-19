---
name: The countable chain condition gives separability in locally connected spaces with countable dispersion
kind: implication
hypotheses: [locally-connected, has-countable-dispersion-set, countable-chain-condition]
conclusion: separable
status: lean
lean: TopologyByExample.DispersionIsolated.separable_of_ccc
---
## Statement

Every [locally connected](../properties/locally-connected.md) space
satisfying the [countable chain condition](../properties/countable-chain-condition.md)
and having a [countable dispersion set](../properties/has-countable-dispersion-set.md)
is [separable](../properties/separable.md).

## Proof

There are [at most countably many isolated points](ccc-countable-isolated-points.md).
Adjoining them to the countable dispersion set gives a
[countable dense set](locally-connected-dispersion-isolated-dense-union.md). $\blacksquare$
