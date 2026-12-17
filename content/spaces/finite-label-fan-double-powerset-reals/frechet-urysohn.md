---
value: true
status: lean
lean: TopologyByExample.MooreRationalFan.finiteLabels
---
## Proof

The [label space](../sigma-product-cantor-cube-double-powerset-reals/frechet-urysohn.md) is Fréchet–Urysohn
and hence countably tight. For a point in the closure of a set in
the product with the fan, restrict the set in turn to each member
of a countable neighbourhood base in the fan coordinate. For each
restriction choose a countable subset whose projection has the
given label in its closure. The union of these subsets still has
the given point in its closure.

All the labels used, including the target label, together involve
only countably many coordinates. The corresponding countable cube
times the fan is metrizable, so a sequence of the chosen points
converges to the given point. This proves the Fréchet–Urysohn
property upstairs. The [closed quotient argument](../moore-rational-fan/frechet-urysohn.md)
then gives it downstairs. $\blacksquare$
