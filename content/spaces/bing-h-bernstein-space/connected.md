---
value: true
status: lean
lean: TopologyByExample.BingHBernsteinSpace.preconnectedSpace
---
## Proof

For every edge $(x, y) \in E(X)$, define $\iota_{x, y} : A \to B(X)$ by $\iota_{x, y}(p_0) = v(x)$,
$\iota_{x, y}(p_1) = v(y)$, and $\iota_{x, y}(s) = e(x, y; s)$ for $s \in A^\circ$. Conditions (2)
and (3) ensure that $\iota_{x, y}$ is continuous, so $\iota_{x, y}(A)$ is a connected subset of
$B(X)$ containing $v(x)$, $v(y)$, and every point of the open edge $(x, y)$ (since
[Bernstein’s connected set $A$ is connected](../bernstein-connected-set/connected.md)). Fixing a
vertex $v(x_0) \in B(X)$, every point of $B(X)$ lies in a connected set $\iota_{x_0, y}(A)$ or
$\iota_{x, y}(A)$ meeting $v(x_0)$ (via $\iota_{x_0, x}(A)$), so $B(X)$ is nonempty and connected.
$\blacksquare$
