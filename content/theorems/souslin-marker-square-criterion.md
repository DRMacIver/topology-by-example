---
name: Exactly when the square of a tree reflecting pairs is Lindelöf
kind: general
concerns: {properties: [lindelof-square, t1]}
status: lean
lean: TopologyByExample.ProjectiveFree.square_iff
---
## Statement

Let $X$ satisfy the hypotheses of the
[selection theorem](souslin-marker-control-of-pairs.md)
with a [$T_1$](../properties/t1.md) colour space. The square $X^2$ is
[Lindelöf](../properties/lindelof-square.md) if and
only if there is just one colour.

## Proof

The one-colour case follows from the
[subspace square theorem](souslin-marker-subspace-squares-one-colour.md).
If there are two distinct colours, their fibres are closed, so the
product of these fibres is closed in $X^2$. It
[fails to be Lindelöf](souslin-marker-fibre-products.md), and hence
so does $X^2$. $\blacksquare$
