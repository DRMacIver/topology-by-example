---
name: Closed extensions preserve containing $\beta\mathbb{N}$
kind: transfer
operator: closed-extension
rule: all-implies
property: contains-beta-nat
status: lean
lean: TopologyByExample.GapTransfers.containsBetaNat_closedExtension
---
## Statement

If $X$ [contains a copy of $\beta\mathbb{N}$](../properties/contains-beta-nat.md), then so does its [closed extension](../operators/closed-extension.md).

## Proof

Composing an embedding of $\beta\mathbb{N}$ into $X$ with the embedding of $X$ into its closed extension yields an embedding of $\beta\mathbb{N}$. $\blacksquare$
