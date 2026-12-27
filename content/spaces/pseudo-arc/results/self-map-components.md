---
name: A dichotomy for components of the self-map space
status: lean
lean: TopologyByExample.PseudoArcConstruction.map_space_dichotomy
---
## Statement

Let $P$ be the pseudo-arc. Either $C(P,P)$ is connected in the
compact-open topology or every nonconstant map is a one-point
component.

## Proof

If a nonconstant map belongs to a component with more than one
point, then that component is a nondegenerate connected family.
The [connected-family theorem](connected-map-spaces.md), applied
with $Z=P$, gives connectedness of $C(P,P)$. $\blacksquare$
