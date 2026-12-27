---
name: K-analytic spaces are Lindelöf Σ-spaces
kind: implication
hypotheses: [k-analytic]
conclusion: lindelof-sigma
status: lean
lean: TopologyByExample.LindelofSigma.of_compactlyAnalytic
---
## Statement

Every [K-analytic](../properties/k-analytic.md) space is a [Lindelöf Σ-space](../properties/lindelof-sigma.md).

## Proof

The compact cover in the definition of a K-analytic space is indexed
by [Baire space](../spaces/baire-space/index.md). The cylinders specified
by finite initial segments form a countable base there. Apply the
[compact cover theorem](lindelof-sigma-upper-semicontinuous.md). $\blacksquare$
