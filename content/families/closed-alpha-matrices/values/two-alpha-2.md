---
property: alpha-2
value: true
when: [two]
status: lean
lean: TopologyByExample.Alpha.NoethMatrix.positive_of_plan
lean_proof: TopologyByExample.Alpha.NoethMatrix.positive_of_plan m h_two
---
In each row [split all infinite traces](../../../spaces/matrix-alpha-2/alpha-2.md)
of the inputs simultaneously, choosing a part outside the
ultrafilter that meets each infinite trace infinitely. For each
input $S_i$ with finite traces on all rows, add its points in rows
numbered at least $i$. Each row gains only finitely many points,
so its selected part still lies outside the ultrafilter. The union
meets every input infinitely and belongs to the ideal.

This verifies the ideal requirement for
[$\alpha_2$](../../../properties/alpha-2.md). The
[third block condition](../index.md) gives the required amalgamation
among sets converging to any specified common limit. $\blacksquare$
