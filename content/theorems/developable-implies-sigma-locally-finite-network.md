---
name: 'Developable spaces have $\sigma$-locally finite networks'
kind: implication
hypotheses: [developable]
conclusion: sigma-locally-finite-network
status: lean
lean: TopologyByExample.NetworkPairs.network_developable
---
## Statement

Developable spaces have $\sigma$-locally finite networks.

## Proof

For each cover in the development, take a
[refinement by countably many discrete families of closed sets](development-discrete-closed-refinements.md).
Each family is locally finite. The union of all these families is a network.
Indeed, given an open neighbourhood of $x$, take a cover in the development
whose members containing $x$ all lie in the neighbourhood. Some closed set
in its refinement contains $x$, and that set lies in the neighbourhood. $\blacksquare$
