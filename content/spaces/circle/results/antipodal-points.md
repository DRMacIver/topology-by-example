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
[injectively path connected](../injectively-path-connected.md), hence path connected by the theorem that
[injectively path connected spaces are path connected](../../../theorems/injectively-path-connected-implies-path-connected.md),
and therefore connected, since
[path connected spaces are connected](../../../theorems/path-connected-implies-connected.md), so $g(S^1)$ is a connected
subset of $\mathbb{R}$ containing $g(1)$ and $g(-1)$, and by
[the theorem that the connected subsets of the line are its intervals](../../real-line/results/connected-subsets.md)
it contains $0$. So $g(z) = 0$ for some $z$, that is, $f(-z) = f(z)$. $\blacksquare$
