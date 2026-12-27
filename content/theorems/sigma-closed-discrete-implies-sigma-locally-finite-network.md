---
name: "Every σ-closed-discrete space has a σ-locally finite network"
kind: implication
hypotheses: [sigma-closed-discrete]
conclusion: sigma-locally-finite-network
status: lean
lean: TopologyByExample.SigmaClosedDiscreteSpace.network
---
## Statement

Every [σ-closed-discrete](../properties/sigma-closed-discrete.md) space
has a [σ-locally finite network](../properties/sigma-locally-finite-network.md).

## Proof

The [singleton families](closed-discrete-cover-sigma-locally-finite-network.md)
of the closed discrete layers are locally finite and together form a network. $\blacksquare$
