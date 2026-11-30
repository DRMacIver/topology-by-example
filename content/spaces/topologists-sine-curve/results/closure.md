---
name: The closure of the sine curve is the closed sine curve
status: lean
lean: TopologyByExample.SineCurves.closure_sineCurve
order: 2
---
## Statement

The closure of $S$ in the plane is the
[closed topologist's sine curve](../../closed-topologists-sine-curve/index.md)
$G \cup (\{0\} \times [-1, 1])$.

## Proof

Since $G \subseteq S \subseteq G \cup (\{0\} \times [-1, 1])$, the closure of $S$ lies between
the closure of $G$ and the closure of $G \cup (\{0\} \times [-1, 1])$. Both are
$G \cup (\{0\} \times [-1, 1])$, since
[this set is the closure of $G$](../../closed-topologists-sine-curve/results/closure-of-the-graph.md)
and is therefore closed. $\blacksquare$
