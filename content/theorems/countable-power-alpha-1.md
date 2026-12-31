---
name: 'A countable power has $\alpha_1$ exactly when its base does'
kind: transfer
operator: countable-power
rule: iff-all
property: alpha-1
status: lean
lean: TopologyByExample.Alpha.one_power_nat_iff
---
## Statement

The [countable power](../operators/countable-power.md) $X^{\mathbb N}$
has [$\alpha_1$](../properties/alpha-1.md) if and only if $X$ does.

## Proof

The [product bound](alpha-1-product-bound.md) applies because every countable
family of functions $f_i\colon\mathbb N\to\mathbb N$ has an eventual
bound $g(n)=\max_{i\le n} f_i(n)$. An empty base gives an empty
power, for which the property is vacuous.

Conversely, $X$ [embeds as the constant sequences](countable-power-diagonal-embedding.md)
and [$\alpha_1$ is hereditary](alpha-properties-hereditary.md).
$\blacksquare$
