---
name: A nontrivial injectively path connected space times an indiscrete space is injectively path connected
kind: transfer
operator: product
clauses:
  - [~arg1.injectively-path-connected, ~arg2.indiscrete, result.injectively-path-connected]
conditions: [arg1.nontrivial]
status: lean
lean: TopologyByExample.injectivelyPathConnectedSpace_prod_indiscrete
lean_proof: "fun _ _ ↦ TopologyByExample.injectivelyPathConnectedSpace_prod_indiscrete"
---
## Statement

If $X$ is [injectively path connected](../properties/injectively-path-connected.md) with at least two points
and $Y$ is [indiscrete](../properties/indiscrete.md), then $X\times Y$ is injectively path connected.

## Proof

Let $(x, i)$ and $(y, j)$ be distinct points of $X \times Y$.

*Case $x \ne y$.* Because $X$ is injectively path connected, there is an injective continuous
path $\gamma : I \to X$ from $x$ to $y$. Define $\beta : I \to Y$ by
$\beta(t) = i$ for $t < 1$ and $\beta(1) = j$; because $Y$ is indiscrete, every
map into $Y$ is continuous. Then $t \mapsto (\gamma(t), \beta(t))$ is a
continuous path in $X \times Y$ from $(x, i)$ to $(y, j)$, and it is injective
because its first coordinate $\gamma$ is injective.

*Case $x = y$.* Then $i \ne j$. Because $X$ has at least two points, we may
choose $w \in X$ with $w \ne x$, and since $X$ is injectively path connected there is an
injective continuous path $\gamma : I \to X$ from $x$ to $w$. Define
$\alpha : I \to X \times Y$ by
$$
\alpha(t) = \begin{cases}
(\gamma(2t), i) & \text{if } 0 \le t \le \tfrac{1}{2}, \\
(\gamma(2 - 2t), j) & \text{if } \tfrac{1}{2} < t \le 1.
\end{cases}
$$
Its first coordinate is continuous on $I$ because the two formulas agree at
$t = \tfrac{1}{2}$ (both equal $w$), and its second coordinate is continuous
because $Y$ is indiscrete; hence $\alpha$ is continuous. Moreover
$\alpha(0) = (x, i)$ and $\alpha(1) = (x, j)$. Finally, $\alpha$ is injective:
it is injective on $[0, \tfrac{1}{2}]$ and on $(\tfrac{1}{2}, 1]$ because
$\gamma$ is injective, and the images of these two intervals are disjoint
because their second coordinates are $i$ and $j \ne i$. $\blacksquare$

The hypothesis that $X$ has at least two points is necessary: if $X$ is a
one-point space and $Y$ is the two-point indiscrete space, then $X \times Y$
has only two points and admits no injective map from $I$, so it is not injectively
path connected.
