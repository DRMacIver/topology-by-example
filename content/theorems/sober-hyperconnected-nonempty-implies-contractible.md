---
name: Nonempty sober hyperconnected spaces are contractible
kind: implication
hypotheses: [sober, hyperconnected]
conditions: [nonempty]
conclusion: contractible
status: lean
lean: TopologyByExample.SpecializationContractions.sober_hyperconnected_contractible
---
## Statement

Every nonempty [sober](../properties/sober.md)
[hyperconnected](../properties/hyperconnected.md) space is
[contractible](../properties/contractible.md).

## Proof

The entire space is irreducible and closed, hence has a generic point
$p$. Every nonempty open set contains $p$. The homotopy defined by
$H(0,x)=x$ and $H(t,x)=p$ for $t>0$ is continuous, since the preimage
of each nonempty open $U$ is $([0,1]\times U)\cup((0,1]\times X)$.
It contracts the space to $p$. $\blacksquare$
