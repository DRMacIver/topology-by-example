---
name: Well-based spaces with a σ-locally finite network are first countable
kind: implication
hypotheses: [well-based, sigma-locally-finite-network]
conclusion: first-countable
status: lean
lean: TopologyByExample.NetworkRadial.firstCountable
---
## Statement

Every [well-based](../properties/well-based.md) space with a
[σ-locally finite network](../properties/sigma-locally-finite-network.md)
is [first countable](../properties/first-countable.md).

## Proof

A well-based space is [radial](well-based-implies-radial.md), hence
[pseudoradial](radial-implies-pseudoradial.md). The network then gives
[countable tightness](pseudoradial-sigma-locally-finite-network-implies-countable-tightness.md),
which [suffices for first countability in a well-based space](well-based-countable-tightness-implies-first-countable.md).
$\blacksquare$
