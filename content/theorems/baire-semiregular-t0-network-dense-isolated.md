---
name: Dense isolated points in semiregular T₀ Baire spaces without nontrivial convergent sequences
kind: general
concerns: {properties: [baire, semiregular, t0, sigma-locally-finite-network, has-nontrivial-convergent-sequence, has-isolated-point]}
status: lean
lean: TopologyByExample.NetworkSequences.dense_isolated
---
## Statement

Let $X$ be a [semiregular](../properties/semiregular.md)
[T₀](../properties/t0.md) [Baire space](../properties/baire.md) with a
[σ-locally finite network](../properties/sigma-locally-finite-network.md).
If $X$ has no [nontrivial convergent sequence](../properties/has-nontrivial-convergent-sequence.md),
then its [isolated points](../properties/has-isolated-point.md) are dense.

## Proof

Every nonempty open subspace is T₀ and therefore
[contains an isolated point of $X$](baire-semiregular-network-open-t0-isolated.md).
This is precisely the density assertion. $\blacksquare$
