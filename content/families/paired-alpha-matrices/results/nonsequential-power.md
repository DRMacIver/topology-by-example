---
name: 'The countable power is not sequential'
order: 4
status: lean
lean: TopologyByExample.Alpha.Crossed.not_sequential_joined_power
---
## Statement

The countable power of a [matrix space with incompatible diagonals](../index.md)
is not [sequential](../../../properties/sequential.md).

## Proof

Projection to the first two coordinates is a quotient map, since it
is continuous and has the continuous section $(x,y)\mapsto(x,y,y,\ldots)$.
Quotients of sequential spaces are sequential and
[the square is not sequential](nonsequential-square.md).
$\blacksquare$
