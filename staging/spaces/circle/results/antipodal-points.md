---
name: Every real function agrees at two antipodal points
status: lean
lean: TopologyByExample.Circle.exists_apply_neg_eq
order: 3
---
## Statement

For every continuous function $f : S^1 \to \mathbb{R}$ there is a point $z \in S^1$
with $f(-z) = f(z)$.

## Proof

The function $g(z) = f(z) - f(-z)$ is continuous on $S^1$, and
$g(-1) = f(-1) - f(1) = -g(1)$. So $0$ lies between $g(1)$ and $g(-1)$. The circle is
[path connected](../path-connected.md), hence connected, so by the intermediate value theorem $g(z) = 0$
for some $z$, that is, $f(-z) = f(z)$. $\blacksquare$
