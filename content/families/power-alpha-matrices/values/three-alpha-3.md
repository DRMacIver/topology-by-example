---
property: alpha-3
value: true
when: [three]
status: lean
lean: TopologyByExample.Alpha.PowerMatrices.positive_of_plan
lean_proof: TopologyByExample.Alpha.PowerMatrices.positive_of_plan m h_three
---
For the ideal, consider the inputs $S_i$ meeting each row in a finite
set. If there are infinitely many, keep their points on rows numbered
at least $i$. Their union meets each row finitely and each of those
inputs infinitely. Otherwise choose, for infinitely many $i$, a row
$n_i$ meeting $S_i$ infinitely. If the range of $n_i$ is finite,
retain those rows. If it is infinite, split it in two infinite sets
and retain the rows in a part outside the ultrafilter. The union of
the inputs restricted to the retained rows lies in the ideal and meets
infinitely many inputs in infinite sets.

Thus the positive condition is [$\alpha_{3}$](../../../properties/alpha-3.md).
The [tests](../index.md) provide an admissible amalgamation of this
kind for any eligible sequence of admissible sets. This gives the
property at the corner, and no infinite set converges elsewhere. $\blacksquare$
