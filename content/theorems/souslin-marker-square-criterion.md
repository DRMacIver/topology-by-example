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
with a $T_1$ colour space. The square is
[Lindelöf](../properties/lindelof-square.md) if and
only if there is just one colour.

## Proof

The one-colour case follows from the
[subspace square theorem](souslin-marker-subspace-squares-one-colour.md).
With two distinct colours their fibres are closed and
their [product fails to be Lindelöf](souslin-marker-fibre-products.md). $\blacksquare$
