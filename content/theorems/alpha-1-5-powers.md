---
name: 'On powers with at least two coordinates $\alpha_{1.5}$ is equivalent to $\alpha_1$'
kind: general
concerns:
  properties: [alpha-1-5, alpha-1]
  operators: [product, countable-power]
status: lean
lean: TopologyByExample.Alpha.half_power_iff
---
## Statement

If $|I|\ge 2$, then the power $X^I$ has
[$\alpha_{1.5}$](../properties/alpha-1-5.md) if and only if it has
[$\alpha_1$](../properties/alpha-1.md).

## Proof

Suppose $X^I$ has $\alpha_{1.5}$ and is nonempty. By the
[product criterion](alpha-1-5-product-criterion.md), if it failed
$\alpha_1$, splitting off one copy of $X$ would leave a product
with no convergent sequence of distinct points. The remaining
product contains a copy of $X$ as the constant functions, so $X$
would have no such sequence and would therefore
[have $\alpha_1$](not-has-nontrivial-convergent-sequence-implies-alpha-1.md).
Since $X^I$ has $\alpha_4$, the
[product bound](alpha-1-product-bound.md) would now give $\alpha_1$
on $X^I$, a contradiction.

The empty space satisfies both properties vacuously. The converse
holds [in every space](alpha-1-implies-alpha-1-5.md). $\blacksquare$
