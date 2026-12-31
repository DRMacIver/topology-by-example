---
name: Lindelöf locally pseudometrizable spaces have density at most $\mathfrak{c}$
kind: implication
hypotheses: [lindelof, locally-pseudometrizable]
conclusion: density-at-most-c
status: lean
lean: TopologyByExample.densityAtMostContinuum_of_lindelof_of_locallyPseudoMetrizable
---
## Statement

Every [Lindelöf](../properties/lindelof.md) [locally pseudometrizable](../properties/locally-pseudometrizable.md) space has [density at most $\mathfrak{c}$](../properties/density-at-most-c.md).

## Proof

Such a space has [weight at most $\mathfrak{c}$](lindelof-locally-pseudometrizable-implies-weight-at-most-c.md). Choosing one point from each nonempty member of a basis of cardinality at most $\mathfrak{c}$ gives a dense subset of cardinality at most $\mathfrak{c}$. $\blacksquare$
