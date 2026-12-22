---
name: Simply connected aspherical spaces are acyclic
kind: implication
hypotheses: [simply-connected, aspherical]
conclusion: acyclic
status: lean
lean: TopologyByExample.LocalHomotopy.acyclic_of_simple
---
## Statement

Every [simply connected](../properties/simply-connected.md)
[aspherical](../properties/aspherical.md) space is [acyclic](../properties/acyclic.md).

## Proof

Every map from the boundary of a positive-dimensional simplex extends over
the simplex. In dimension one this follows from path connectedness. In
dimension $n\ge 2$ the boundary is an $(n-1)$-sphere and $\pi_{n-1}(X)$ vanishes.

Fix a point and cone singular simplices to it inductively. On each new
simplex prescribe the original simplex on the face opposite the new
vertex and the previously chosen cones on its other faces. These
prescriptions agree on intersections, so the extension property fills
the simplex. Inserting the new vertex first gives the boundary identity
$\partial C\sigma=\sigma-C\partial\sigma$ on augmented chains. Thus every
reduced cycle bounds. $\blacksquare$
