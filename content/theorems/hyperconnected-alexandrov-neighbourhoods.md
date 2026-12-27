---
name: Weak contractibility of neighbourhoods in hyperconnected Alexandrov spaces
kind: general
concerns: {properties: [alexandrov, hyperconnected, weakly-contractible]}
status: lean
lean: TopologyByExample.HyperconnectedSpecialization.weakContractible_of_alexandrov_interior
---
## Statement

Every subspace with nonempty interior in a
[hyperconnected](../properties/hyperconnected.md)
[Alexandrov](../properties/alexandrov.md) space is
[weakly contractible](../properties/weakly-contractible.md).

## Proof

The smallest open neighbourhoods of any two points meet.
Thus the specialisation preorder is upward directed, which
[gives weak contractibility on all such subspaces](directed-specialisation-neighbourhoods.md).
$\blacksquare$
