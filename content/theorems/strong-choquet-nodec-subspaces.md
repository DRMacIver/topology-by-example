---
name: 'Strongly Choquet subspaces of nodec spaces are the $G_\delta$ subspaces'
kind: general
concerns:
  properties: [strongly-choquet, gdelta-space, gdelta-diagonal, nodec]
status: lean
lean: TopologyByExample.RigidTraces.strong_gdelta
---
## Statement

Suppose $X$ is a [strongly Choquet](../properties/strongly-choquet.md)
[nodec](../properties/nodec.md) space where both the
[diagonal](../properties/gdelta-diagonal.md) and
[every closed subset](../properties/gdelta-space.md) are $G_\delta$.
A subspace $A$ of $X$ is strongly Choquet exactly when it is
$G_\delta$ in $X$.

## Proof

A [$G_\delta$ subspace of a strongly Choquet space](strongly-choquet-gdelta-subspaces.md)
is strongly Choquet. Conversely, if $A$ is strongly Choquet the
[diagonal argument](strongly-choquet-subspace-baire-property.md)
shows $\overline A\setminus A$ is meagre in $X$. Every meagre set
in a nodec space is $F_\sigma$, since it is a countable union of
nowhere dense sets and each of those is closed. Hence
$A=\overline A\cap(X\setminus(\overline A\setminus A))$ is a
finite intersection of $G_\delta$ sets. $\blacksquare$
