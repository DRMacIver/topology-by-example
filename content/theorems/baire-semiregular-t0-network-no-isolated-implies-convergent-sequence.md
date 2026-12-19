---
name: Nontrivial convergent sequences in semiregular T₀ Baire spaces without isolated points
kind: implication
hypotheses: [baire, semiregular, sigma-locally-finite-network, t0, ~empty-space-property, ~has-isolated-point]
conclusion: has-nontrivial-convergent-sequence
status: lean
lean: TopologyByExample.NetworkSequences.sequence
---
## Statement

Every [nonempty](../properties/empty-space-property.md)
[semiregular](../properties/semiregular.md) [T₀](../properties/t0.md)
[Baire space](../properties/baire.md) with a
[σ-locally finite network](../properties/sigma-locally-finite-network.md)
and no [isolated points](../properties/has-isolated-point.md) has a
[nontrivial convergent sequence](../properties/has-nontrivial-convergent-sequence.md).

## Proof

Otherwise the [isolated points would be dense](baire-semiregular-t0-network-dense-isolated.md).
The empty set cannot be dense in a nonempty space. $\blacksquare$
