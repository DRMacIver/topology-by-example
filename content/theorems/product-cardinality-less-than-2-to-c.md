---
name: 'Products and cardinality less than $2^{\mathfrak c}$'
kind: transfer
operator: product
rule: iff-all
property: cardinality-less-than-2-to-c
conditions: [arg1.nonempty, arg2.nonempty]
status: lean
lean: TopologyByExample.CardinalBounds.lt_powerContinuum_prod
---
## Statement

If $X$ and $Y$ are nonempty, then the [product](../operators/product.md) $X \times Y$ has [cardinality less than $2^{\mathfrak c}$](../properties/cardinality-less-than-2-to-c.md) if and only if both $X$ and $Y$ do.

## Proof

Since $2^{\mathfrak c}$ is infinite, the product of two cardinals less than $2^{\mathfrak c}$ is less than
$2^{\mathfrak c}$. Conversely, $|X| \le |X \times Y|$ because $Y$ is nonempty, and $|Y| \le |X \times Y|$ because $X$ is
nonempty. $\blacksquare$
