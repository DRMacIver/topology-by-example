---
name: 'Dense subspaces of countable powers of leading-index groups have $\alpha_{1.5}$ exactly when the label power has $\alpha_1$'
kind: general
concerns:
  properties: [countable, t1, almost-discrete, alpha-1, alpha-1-5]
  operators: [product, countable-power]
status: lean
lean: TopologyByExample.Alpha.Leading.dense_power_half_iff
---
## Statement

Take a [leading-index group](../families/leading-index-groups/index.md)
$G$ with [$T_1$](../properties/t1.md) label space $X$, and suppose
each nonroot label is isolated. For any countable $I$ and dense
$D\subseteq G^I$, the space $D$ has
[$\alpha_{1.5}$](../properties/alpha-1-5.md) exactly when $X^I$ has
[$\alpha_1$](../properties/alpha-1.md).

## Proof

Suppose $D$ has $\alpha_{1.5}$. The
[full power $G^I$ has it too](leading-index-dense-power-alpha.md).
If $I$ is nonempty, the constant tuples give a copy of $G$, so $G$
has $\alpha_{1.5}$ by [heredity](alpha-properties-hereditary.md).
Thus $X$ [has $\alpha_1$](../families/leading-index-groups/results/half.md)
and this [passes to its countable powers](alpha-1-product-bound.md).
If $I$ is empty the label power is a singleton and has $\alpha_1$
automatically.

Conversely, $\alpha_1$ on $X^I$ gives
[$\alpha_1$ on $G^I$](leading-index-power-alpha.md), hence
[$\alpha_{1.5}$](alpha-1-implies-alpha-1-5.md). Restrict to $D$.
$\blacksquare$
