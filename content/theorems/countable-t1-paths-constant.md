---
name: In a countable T₁ space only equal points are joined by a path
kind: general
status: lean
lean: Joined.eq_of_countable
concerns:
  properties: [path-connected, countable, t1]
---
## Statement

Let $Y$ be a [countable](../properties/countable.md) [T₁](../properties/t1.md)
space. If two points $x, y \in Y$ are joined by a path, then $x = y$.

## Proof

Let $\gamma : [0, 1] \to Y$ be a path from $x$ to $y$. The sets
$\gamma^{-1}(\{z\})$, for $z \in Y$, are closed, since points of $Y$ are closed and
$\gamma$ is continuous; they are pairwise disjoint, countably many, and their union
is $[0, 1]$. The interval $[0, 1]$ is compact, connected and Hausdorff, so by
[Sierpiński's theorem](sierpinski-theorem.md) it meets only one of them. So
$\gamma$ is constant, and $x = \gamma(0) = \gamma(1) = y$. $\blacksquare$

In particular a countable T₁ space with at least two points is not
[path connected](../properties/path-connected.md).
