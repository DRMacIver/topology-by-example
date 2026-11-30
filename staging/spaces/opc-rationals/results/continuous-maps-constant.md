---
name: Continuous maps to Hausdorff spaces are constant
status: lean
lean: TopologyByExample.OpcRationals.apply_eq_apply
order: 2
---
## Statement

Let $Y$ be a Hausdorff space. Every continuous map $f \colon X^* \to Y$ is
constant.

## Proof

We show that $f(y) = f(\infty)$ for every $y \in X^*$. Suppose that
$f(y) \ne f(\infty)$, and let $U$ and $V$ be disjoint open sets of $Y$ with
$f(y) \in U$ and $f(\infty) \in V$. Then $f^{-1}(V)$ is an open set containing
$\infty$, so it is [dense](neighbourhoods-of-infinity-dense.md), and
$f^{-1}(U)$ is a nonempty open set, since it contains $y$. So the two sets
meet, at a point $z$ with $f(z) \in U \cap V$, which contradicts
$U \cap V = \emptyset$. $\blacksquare$

The space $X^*$ is nonetheless not
[hyperconnected](../../../properties/hyperconnected.md): the sets
$(0, 1) \cap \mathbb{Q}$ and $(2, 3) \cap \mathbb{Q}$ are disjoint nonempty
open subsets of $X^*$.
