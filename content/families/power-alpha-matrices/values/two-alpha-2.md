---
property: alpha-2
value: true
when: [two]
status: lean
lean: TopologyByExample.Alpha.PowerMatrices.positive_of_plan
lean_proof: TopologyByExample.Alpha.PowerMatrices.positive_of_plan m h_two
---
For the ideal, [split the infinite traces](../../../spaces/matrix-alpha-2/alpha-2.md)
within each row into two disjoint selections, each meeting all its
infinite traces infinitely often. Retain one selection outside the
ultrafilter. For each input $S_i$ with finite traces on all rows, add
its points in rows numbered at least $i$. This adds only finitely many
points to each row and leaves every row outside the ultrafilter.
The resulting set meets every input infinitely often.

Thus the positive condition is [$\alpha_{2}$](../../../properties/alpha-2.md).
The [tests](../index.md) provide an admissible amalgamation of this
kind for any eligible sequence of admissible sets. This gives the
property at the corner, and no infinite set converges elsewhere. $\blacksquare$
