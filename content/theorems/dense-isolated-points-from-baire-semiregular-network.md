---
name: 'A network criterion for density of isolated points in Baire spaces'
kind: implication
hypotheses: [baire, semiregular, sigma-locally-finite-network, t0, ~has-nontrivial-convergent-sequence]
conclusion: dense-isolated-points
status: lean
lean: TopologyByExample.NetworkSequences.dense_isolated
---
## Statement

If a [semiregular](../properties/semiregular.md)
[$T_0$](../properties/t0.md) [Baire space](../properties/baire.md)
has a [σ-locally finite network](../properties/sigma-locally-finite-network.md)
and no [nontrivial convergent sequence](../properties/has-nontrivial-convergent-sequence.md),
then its [isolated points are dense](../properties/dense-isolated-points.md).

## Proof

Under these hypotheses [each nonempty open set contains an isolated
point](baire-semiregular-network-open-t0-isolated.md), which is exactly
the required density. $\blacksquare$
