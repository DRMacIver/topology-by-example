---
name: Fixed points and category for locally path connected spaces with compact tests
kind: implication
hypotheses: [r1, k-omega-1-space, locally-path-connected, fixed-point-property]
conclusion: baire
status: lean
lean: TopologyByExample.FixedPointProperty.baireSpace_of_r1_kOmega
---
## Statement

A [locally path connected](../properties/locally-path-connected.md)
[$R_1$](../properties/r1.md) [$k_{\omega,1}$-space](../properties/k-omega-1-space.md)
with the [fixed-point property](../properties/fixed-point-property.md)
is [Baire](../properties/baire.md).

## Proof

In the Kolmogorov quotient the images of the compact testing sets
are compact Hausdorff and still test closedness. This quotient is
therefore [normal Hausdorff](k-omega-3-space-implies-normal-hausdorff.md).
Pulling back continuous functions gives complete regularity of $X$.
The closure of a compact set in $X$ is compact, since it is the full
preimage of its compact image in the quotient, and all open sets are
saturated.

The space is [hemicompact](regular-k-omega-1-space-implies-hemicompact.md).
Taking finite unions and then closures gives increasing closed compact
sets $F_n$ eventually containing each compact set. The interiors of
these sets have dense union. Indeed, in any nonempty open set missing
all the interiors, one could choose $x_0$ outside $F_0$ and then
$x_{n+1}$ outside $F_{n+1}$ in the open path component of $x_n$
remaining after removal of $F_n$. These
[escaping paths](escaping-paths-fixed-point.md) are impossible.

Every nonempty open set now contains a nonempty open part of some
$F_n$. A compact $R_1$ space is Baire, since its Kolmogorov quotient
is compact Hausdorff and the quotient preserves the lattice of open
sets. Thus every nonempty open set contains a nonempty open Baire
subspace, as required. $\blacksquare$
