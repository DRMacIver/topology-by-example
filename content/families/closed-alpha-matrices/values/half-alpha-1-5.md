---
property: alpha-1-5
value: true
when: [half]
status: lean
lean: TopologyByExample.Alpha.NoethMatrix.positive_of_plan
lean_proof: TopologyByExample.Alpha.NoethMatrix.positive_of_plan m h_half
---
For the [ideal with two ultrafilter tests](../../alpha-matrices/index.md),
split a pairwise disjoint sequence of infinite sets into the
even-indexed and odd-indexed sets. The two unions cannot both fail
the ideal test. Otherwise the two sets of exceptional rows belong
to the ultrafilter and hence share a row. In that row two disjoint
traces would both belong to the ultrafilter. A union passing the test
therefore gives an amalgamation containing infinitely many whole
inputs.

This verifies the ideal requirement for
[$\alpha_{1.5}$](../../../properties/alpha-1-5.md). The
[third block condition](../index.md) makes such an amalgamation
available among sets converging to any specified common limit. $\blacksquare$
