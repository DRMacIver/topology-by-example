---
name: 'The property $\alpha_3$ in countable powers'
kind: transfer
operator: countable-power
rule: iff-all
property: alpha-3
status: lean
lean: TopologyByExample.Alpha.three_power_nat_iff
---
## Statement

The [countable power](../operators/countable-power.md) $X^{\mathbb N}$
has [$\alpha_3$](../properties/alpha-3.md) if and only if $X$ does.

## Proof

If $X$ has $\alpha_3$, its power does by the
[countable product theorem](countable-products-alpha-2-3.md).

Conversely, $X$ [embeds as the constant sequences](countable-power-diagonal-embedding.md)
and [$\alpha_3$ is hereditary](alpha-properties-hereditary.md).
$\blacksquare$
