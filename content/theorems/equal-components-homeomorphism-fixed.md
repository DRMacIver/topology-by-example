---
name: Fixed points on a sum of homeomorphic connected spaces
kind: general
concerns: {properties: [locally-connected, connected, homeomorphism-fixed-point-property]}
status: lean
lean: TopologyByExample.HomeoGroups.connected_of_equal_components
---
## Statement

A locally connected space whose connected components are mutually
homeomorphic has a fixed-point-free homeomorphism if it is disconnected.

## Proof

Choose an identification of each component with the same space
$Y$. Since the components are open, the space is homeomorphic to
$I\times Y$ with $I$ the discrete set of components. If $I$ has
at least two points, it admits a
[fixed-point-free permutation](discrete-hfpp-implies-subsingleton.md).
Its product with the identity on $Y$ has no fixed points. $\blacksquare$
