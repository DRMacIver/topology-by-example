---
name: 'Continuous maps determined on a single level'
order: 5
status: lean
lean: TopologyByExample.OrdinalTail.truncates
when: [long]
---
## Statement

Suppose $\operatorname{cf} I>\aleph_1$. For every continuous map
$f$ from $G$ to a first countable $T_1$ space there is a $b\in I$
with $f=f\circ r_b$, where $r_b$ is the [level retraction](levels.md).

## Proof

The map $f$ is locally constant. Indeed, the inverse image of
a singleton is open by the [P-space property](../values/p-space.md).
On any [Lindelöf level](levels.md), countably many basic sets
of constancy suffice to cover the level. Agreement on the
union of their tests forces equal values there.

Suppose no such $b$ exists. For each $\alpha<\omega_1$ in turn,
take $b_\alpha$ strictly above all preceding cuts and all
preceding stabilisation points, choose $x_\alpha$ with
$$
f(x_\alpha)\ne f(r_{b_\alpha}(x_\alpha)),
$$
and choose a stabilisation point for $x_\alpha$. Each pair
can differ only between its cut and its stabilisation point.
These intervals are disjoint.

All the pairs lie in a single level by the cofinality bound.
The countable test for that level misses one of the intervals,
a contradiction. $\blacksquare$
