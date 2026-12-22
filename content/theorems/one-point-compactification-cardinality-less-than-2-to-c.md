---
name: 'The one-point compactification and cardinality less than $2^{\mathfrak c}$'
kind: transfer
operator: one-point-compactification
rule: iff-all
property: cardinality-less-than-2-to-c
status: lean
lean: TopologyByExample.CardinalBounds.lt_powerContinuum_onePoint
---
## Statement

The [one-point compactification](../operators/one-point-compactification.md) of $X$ has [cardinality less than $2^{\mathfrak c}$](../properties/cardinality-less-than-2-to-c.md) if and only if $X$ does.

## Proof

The compactification has cardinality $|X| + 1$. Since $2^{\mathfrak c}$ is infinite, $|X| < 2^{\mathfrak c}$ implies
$|X| + 1 < 2^{\mathfrak c}$. The converse holds because $|X| \le |X| + 1$. $\blacksquare$
