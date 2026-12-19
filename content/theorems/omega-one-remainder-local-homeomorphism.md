---
name: No local homeomorphism from $\omega_1^*$ to $\mathbb N^*$
kind: general
concerns:
  operators: [discrete-remainder]
  spaces: [stone-cech-remainder, omega-one-remainder]
status: lean
lean: TopologyByExample.DiscreteRemainder.no_localHomeomorph_omegaOne
---
## Statement

There is no local homeomorphism from the
[remainder of discrete $\omega_1$](../spaces/omega-one-remainder/index.md)
to the [remainder of the natural numbers](../spaces/stone-cech-remainder/index.md).
A map is a *local homeomorphism* if every point has an open
neighbourhood mapped homeomorphically onto an open set.

## Proof

The [cardinal inequality for local homeomorphisms](discrete-remainder-local-homeomorphisms.md)
would give $\aleph_1\le\aleph_0$. $\blacksquare$
