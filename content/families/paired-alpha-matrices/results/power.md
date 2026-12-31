---
name: 'The countable power fails $\alpha_4$'
order: 2
status: lean
lean: TopologyByExample.Alpha.Crossed.not_four_joined_power
---
## Statement

The countable power of a [matrix space with incompatible diagonals](../index.md)
fails [$\alpha_4$](../../../properties/alpha-4.md).

## Proof

The map $(x,y)\mapsto (x,y,y,\ldots)$ is continuous and projection
onto the first two coordinates is a continuous left inverse. Thus
the square embeds in the countable power. Since the
[square fails $\alpha_4$](square.md) and
[$\alpha_4$ is hereditary](../../../theorems/alpha-properties-hereditary.md),
the power also fails $\alpha_4$. $\blacksquare$
