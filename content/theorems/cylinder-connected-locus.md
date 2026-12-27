---
name: 'Where a mapping cylinder has connected neighbourhood bases'
kind: general
concerns: {properties: [locally-connected, totally-disconnected]}
status: lean
lean: TopologyByExample.IsMappingCylinder.hasConnectedBasisAt_iff
---
## Statement

Suppose a [mapping cylinder](cylinder-deformation.md) has locally
connected base $A$. Suppose the label space $K$ is totally disconnected
and has no isolated points. Exactly the points of $A$ have a basis of
connected neighbourhoods.

## Proof

The [base criterion](cylinder-connected-bases.md) deals with $A$.
Away from $A$ the quotient gives a product $(0,1]\times K$.
Projection to $K$ sends a connected neighbourhood in this open set
to a connected neighbourhood. Such a neighbourhood would be a singleton,
giving an isolated point of $K$. $\blacksquare$
