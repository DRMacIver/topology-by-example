---
name: A product of nonempty spaces is aspherical iff both factors are
kind: transfer
operator: product
rule: iff-all
property: aspherical
conditions: [arg1.nonempty, arg2.nonempty]
status: lean
lean: TopologyByExample.CWComplexes.prod_aspherical_iff
---
## Statement

If $X$ and $Y$ are nonempty, then the [product](../operators/product.md) $X \times Y$ is [aspherical](../properties/aspherical.md) if and only if both $X$ and $Y$ are aspherical.

## Proof

For every $n \ge 2$ and every $(x, y) \in X \times Y$, coordinate projection gives a bijection $\pi_n(X \times Y, (x, y)) \cong \pi_n(X, x) \times \pi_n(Y, y)$. Thus every higher homotopy group of $X \times Y$ is trivial if and only if every higher homotopy group of both $X$ and $Y$ is trivial. $\blacksquare$
