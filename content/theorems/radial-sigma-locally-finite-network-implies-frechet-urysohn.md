---
name: Radial spaces with a σ-locally finite network are Fréchet–Urysohn
kind: implication
hypotheses: [radial, sigma-locally-finite-network]
conclusion: frechet-urysohn
status: lean
lean: TopologyByExample.NetworkRadial.frechetUrysohn
---
## Statement

Every [radial](../properties/radial.md) space with a
[σ-locally finite network](../properties/sigma-locally-finite-network.md)
is [Fréchet–Urysohn](../properties/frechet-urysohn.md).

## Proof

Radial spaces are [pseudoradial](radial-implies-pseudoradial.md),
so the network gives
[countable tightness](pseudoradial-sigma-locally-finite-network-implies-countable-tightness.md).
A [countably tight radial space is Fréchet–Urysohn](radial-countable-tightness-implies-frechet-urysohn.md).
$\blacksquare$
