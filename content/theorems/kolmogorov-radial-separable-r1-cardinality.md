---
name: "Counting distinguishable points in separable radial R₁ spaces"
kind: general
concerns: {properties: [radial, separable, r1, cardinality-at-most-c]}
status: lean
lean: TopologyByExample.QuotientRadial.radial_separable
---
## Statement

For a separable radial $R_1$ space $X$, the
[Kolmogorov quotient](../operators/kolmogorov-quotient.md) has cardinality
at most $\mathfrak c$.

## Proof

The quotient is Hausdorff since $X$ is $R_1$, and is separable by
taking the image of a countable dense set. It is radial since the
projection is continuous, closed and onto. Indeed, lift a closure
point to a point of the closure of the full preimage and project
a witnessing transfinite sequence back down. Now apply the
[separable radial bound](t2-radial-separable-implies-cardinality-at-most-c.md). $\blacksquare$
