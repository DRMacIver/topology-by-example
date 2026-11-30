---
name: The path components are the graph and the origin
status: lean
lean: TopologyByExample.TopologistsSineCurve.joined_iff
order: 1
---
## Statement

Two points of $S$ are joined by a path in $S$ if and only if they are both the origin or both
lie in $G$. Equivalently, since $p$ is the only point of $S$ with first coordinate $0$: two
points are joined by a path if and only if either both have first coordinate $0$ or neither has.

## Proof

*If.* Two points $(a, \sin(1/a))$ and $(b, \sin(1/b))$ of $G$ are joined by the path
$t \mapsto (x_t, \sin(1/x_t))$ with $x_t = (1 - t)a + tb$, $t \in [0, 1]$, which is continuous
since $x_t$ stays in $(0, 1]$, where $x \mapsto \sin(1/x)$ is continuous. The constant path
joins $p$ to itself.

*Only if.* The space $S$ is a subspace of the
[closed topologist's sine curve](../../closed-topologists-sine-curve/index.md)
$\overline{S} = G \cup (\{0\} \times [-1, 1])$, so a path in $S$ is also a path in
$\overline{S}$. In $\overline{S}$
[no path joins a point of $\{0\} \times [-1, 1]$ to a point of $G$](../../closed-topologists-sine-curve/results/path-components.md),
so no path in $S$ joins $p$ to a point of $G$. $\blacksquare$
