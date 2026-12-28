---
name: From locally countable layers to a σ-locally finite $\pi$-base in almost P-spaces
kind: implication
hypotheses: [sigma-locally-countable-base, almost-p-space]
conclusion: sigma-locally-finite-pi-base
status: lean
lean: TopologyByExample.HasSigmaLocallyCountableBase.piBase_of_almostP
---
## Statement

Every [almost P-space](../properties/almost-p-space.md) with a
[σ-locally countable base](../properties/sigma-locally-countable-base.md)
has a [σ-locally finite $\pi$-base](../properties/sigma-locally-finite-pi-base.md).

## Proof

Fix a point $x$ of a nonempty open set $U$. For each locally
countable layer of the base choose an open neighbourhood of $x$
meeting only countably many members of that layer. Their intersection
with $U$ is a nonempty $G_\delta$ set, so its interior is nonempty.
This interior meets only countably many members of the whole base.
The [criterion for a σ-locally finite $\pi$-base](sigma-locally-countable-base-pi-base-criterion.md)
applies. $\blacksquare$
