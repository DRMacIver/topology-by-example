---
name: The uniform-height cone over a Menger space is Menger
kind: transfer
operator: uniform-cone
rule: all-implies
property: menger
status: lean
lean: TopologyByExample.SatX3.wins_uniformCone
lean_proof: "TopologyByExample.SatX3.wins_uniformCone h1"
---
## Statement

If $X$ is [Menger](../properties/menger.md), then so is the
[uniform-height cone](../operators/uniform-cone.md) $C_u(X)$.

## Proof

The product $X \times [0,1]$ is Menger, since [the product of a Menger space and a compact space is
Menger](product-menger-compact.md). The map $X \times [0,1] \to C_u(X)$ sending $(x,t)$ to $(x,t)$ for
$t > 0$ and $(x,0)$ to the apex $v$ is continuous and onto. It is continuous at points of positive height
because the cone near such a point is the product. It is continuous at $(x,0)$ because every
neighbourhood of $v$ contains all points of height below some $\varepsilon > 0$, and these have a preimage
containing $X \times [0,\varepsilon)$. Continuous images of Menger spaces are Menger: pull a sequence of
open covers back, choose finite subfamilies for the pulled-back covers, and take the corresponding members
of the original covers, whose images cover. If $X$ is empty the cone is a single point. $\blacksquare$
