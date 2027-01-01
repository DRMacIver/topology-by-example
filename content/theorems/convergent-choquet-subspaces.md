---
name: Convergent strategies on subspaces
kind: general
status: lean
lean: TopologyByExample.ConvergentlyStronglyChoquetSpace.of_inducing
concerns:
  properties: [convergently-strongly-choquet]
---
## Statement

If $X$ is [convergently strongly Choquet](../properties/convergently-strongly-choquet.md), then so is each subspace $F\cap\bigcap_n O_n$ with $F$ closed and each $O_n$ open. More generally the same holds for every space carrying the topology induced by a map onto this intersection.

## Proof

Simulate the ambient strategy. At stage $n$ lift the marked open set to an ambient open set with that inverse image, intersect it with $O_n$ and the last ambient reply, and mark the image of the point. Return the inverse image of the new reply. The ambient limit lies in every $O_n$ and in $F$, since every neighbourhood of the limit contains a move meeting $F$. Any preimage of the limit belongs to every original move. Inverse images of the ambient neighbourhoods form a neighbourhood base there. $\blacksquare$
