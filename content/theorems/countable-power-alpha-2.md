---
name: 'The property $\alpha_2$ in countable powers'
kind: transfer
operator: countable-power
rule: iff-all
property: alpha-2
status: lean
lean: TopologyByExample.Alpha.two_power_nat_iff
---
## Statement

The [countable power](../operators/countable-power.md) $X^{\mathbb N}$
has [$\alpha_2$](../properties/alpha-2.md) if and only if $X$ does.

## Proof

If $X$ has $\alpha_2$, its power does by the
[countable product theorem](countable-products-alpha-2-3.md).

Conversely, $X$ [embeds as the constant sequences](countable-power-diagonal-embedding.md)
and [$\alpha_2$ is hereditary](alpha-properties-hereditary.md).
$\blacksquare$
