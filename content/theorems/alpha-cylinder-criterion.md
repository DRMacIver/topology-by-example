---
name: 'The $\alpha$-properties of cylinders'
kind: general
concerns:
  properties: [alpha-1, alpha-1-5, alpha-2, alpha-3, alpha-4, first-countable, has-nontrivial-convergent-sequence]
  operators: [product]
status: lean
lean: TopologyByExample.Alpha.cylinder_iff
---
## Statement

Let $Y$ be [first countable](../properties/first-countable.md)
and admit a [convergent sequence of distinct points](../properties/has-nontrivial-convergent-sequence.md).
For $k=1,2,3,4$, the cylinder $X\times Y$ has $\alpha_k$ if and only
if $X$ does. The cylinder has $\alpha_{1.5}$ if and only if $X$ has
$\alpha_1$.

## Proof

Each slice at a fixed height is a copy of $X$, giving the necessary
condition for integer $k$ by [heredity](alpha-properties-hereditary.md).
For $\alpha_{1.5}$, the sequence in $Y$
[forces $\alpha_1$ in $X$](product-alpha-1-5-convergent-sequence.md).

Conversely, $Y$ has [$\alpha_1$](first-countable-implies-alpha-1.md)
and hence all the weaker properties. Apply the product theorems for
[$\alpha_1$](product-alpha-1.md), [$\alpha_2$](product-alpha-2.md)
and [$\alpha_3$](product-alpha-3.md). For $\alpha_4$ apply the
[mixed product theorem](product-alpha-3-alpha-4.md) with $Y$ as
the $\alpha_3$ factor. Finally if $X$ has $\alpha_1$, so does the
product and therefore it [has $\alpha_{1.5}$](alpha-1-implies-alpha-1-5.md).
$\blacksquare$
