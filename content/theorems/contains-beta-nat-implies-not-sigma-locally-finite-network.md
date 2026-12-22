---
name: A $\sigma$-locally finite network excludes $\beta\mathbb N$
kind: implication
hypotheses: [contains-beta-nat]
conclusion: ~sigma-locally-finite-network
status: lean
lean: TopologyByExample.ContainsBetaNat.not_network
---
## Statement

A space [containing a copy of $\beta\mathbb N$](../properties/contains-beta-nat.md) cannot have a [$\sigma$-locally finite network](../properties/sigma-locally-finite-network.md).

## Proof

Intersecting the members of such a network with the copy gives a
$\sigma$-locally finite network there. Since the copy is regular,
[every closed set would be a $G_\delta$](regular-sigma-locally-finite-network-implies-gdelta-space.md),
[which is impossible](contains-beta-nat-implies-not-gdelta-space.md). $\blacksquare$
