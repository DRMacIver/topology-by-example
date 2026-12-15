---
name: Trivial first homology of a star of pointed copies
kind: transfer
operator: point-star
clauses:
  - [~arg1.trivial-first-homology, result.trivial-first-homology]
conditions: [arg1.nonempty]
lean_proof: "fun h ↦ by let := h; exact TopologyByExample.PointStar.trivialFirst"
status: lean
lean: TopologyByExample.PointStar.trivialFirst
---
## Statement

If a nonempty space $X$ has [trivial first homology](../properties/trivial-first-homology.md),
then so does its [star of pointed copies](../operators/point-star.md).

## Proof

Apply the [vanishing result](point-star-vanishing.md) to degree one
with integer coefficients. $\blacksquare$
