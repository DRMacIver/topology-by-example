---
name: "Homotopy groups in dimension one with weak Hausdorff quotient"
kind: general
concerns: {operators: [kolmogorov-quotient], properties: [weak-hausdorff, dim-at-most-one, aspherical, torsion-free-fundamental-group]}
status: lean
lean: TopologyByExample.KolmogorovQuotient.homotopy_of_weakHausdorff
---
## Statement

If $X$ has [covering dimension at most one](../properties/dim-at-most-one.md)
and its [Kolmogorov quotient](../operators/kolmogorov-quotient.md) is
[weak Hausdorff](../properties/weak-hausdorff.md), then $X$ is
[aspherical](../properties/aspherical.md) and has a
[torsion-free fundamental group](../properties/torsion-free-fundamental-group.md).

## Proof

Choose one representative of each class. The section so obtained is
continuous, since every open set is saturated. The
[dimension bound for retracts](retract-covering-dimension.md) therefore
gives dimension at most one for the quotient. It is
[aspherical](weak-hausdorff-dimension-one-aspherical.md) and has a
[torsion-free fundamental group](weak-hausdorff-dimension-one-torsion-free.md).
These conclusions pass to $X$ since the projection is a
[homotopy equivalence](kolmogorov-quotient-homotopy-equivalence.md). $\blacksquare$
