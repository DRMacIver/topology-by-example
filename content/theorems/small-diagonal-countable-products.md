---
name: Small diagonals of countable products
kind: general
concerns: {properties: [small-diagonal, t1]}
status: lean
lean: TopologyByExample.SmallDiagonal.pi
---
## Statement

A countable product of [T₁](../properties/t1.md) spaces with [small diagonals](../properties/small-diagonal.md)
has a small diagonal.

## Proof

The coordinate projections are continuous and separate points.
Apply the [separating maps test](small-diagonal-separating-maps.md). $\blacksquare$
