---
name: If every neighbourhood of a point is dense, every continuous map to a Hausdorff space is constant
kind: general
status: lean
lean: TopologyByExample.apply_eq_of_forall_mem_nhds_dense
concerns:
  properties: [t2, strongly-connected]
---
## Statement

Let $X$ be a space with a point $x$ every neighbourhood of which is dense in $X$, and let $Y$
be a [Hausdorff](../properties/t2.md) space. Then every continuous map $f \colon X \to Y$ is
constant: $f(y) = f(x)$ for every $y \in X$.

## Proof

Suppose that $f(y) \ne f(x)$, and let $U$ and $V$ be disjoint open subsets of $Y$ with
$f(y) \in U$ and $f(x) \in V$. Then $f^{-1}(V)$ is an open set containing $x$, so it is
dense, and $f^{-1}(U)$ is a nonempty open set, since it contains $y$. So they meet, at a
point $z$ with $f(z) \in U \cap V$, which is impossible. $\blacksquare$
