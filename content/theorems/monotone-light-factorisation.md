---
name: "The monotone–light factorisation"
kind: general
concerns: {properties: [compact, t2, connected, totally-disconnected]}
status: lean
lean: TopologyByExample.MonotoneLight.factorization
---
## Statement

Every continuous map $f:A\to B$ from a [compact](../properties/compact.md)
[Hausdorff](../properties/t2.md) space to a Hausdorff space factors as
$A\xrightarrow{p}Y\xrightarrow{q}B$ through a compact Hausdorff space.
Here $p$ is a continuous surjection with connected fibres (a monotone map)
and $q$ is continuous with [totally disconnected](../properties/totally-disconnected.md)
fibres (a light map).

## Proof

Identify two points precisely when they belong to the same connected
component of a fibre of $f$. Let $p$ be the quotient map and $q$ the
induced map. Compactness passes to the quotient.

To separate two classes over the same $b$, separate their components
by a [clopen partition](compact-t2-component-quasi-component.md) of
the compact Hausdorff fibre. Take disjoint
open neighbourhoods of the two parts in $A$. Since $f$ is closed,
their union contains the preimage of an open neighbourhood of $b$.
Within that preimage the two open sets are saturated, since each
component lies wholly on one side. Their images separate the classes.
Classes over distinct points are already separated by $q$.

Now $p$ is closed. The inverse image under $p$ of any connected set
is connected. Indeed, the restriction over that set is still a closed
surjection, and a separation of its domain would descend to a separation
of its range because the fibres are connected. Thus a nonempty connected subset
of a fibre of $q$ has inverse image in just one component of a fibre of
$f$, so contains at most one point. $\blacksquare$
