---
name: One-point compactification preserves containing a copy of βℕ
kind: transfer
operator: one-point-compactification
rule: all-implies
property: contains-beta-nat
status: lean
lean: TopologyByExample.CompactHausdorff.onePoint_containsBetaNat_of_arg
---
## Statement

If $X$ [contains a copy of $\beta\mathbb{N}$](../properties/contains-beta-nat.md), then so does its [one-point compactification](../operators/one-point-compactification.md) $\alpha(X)$.

## Proof

The canonical embedding $X \hookrightarrow \alpha(X)$ composes with any embedding of $\beta\mathbb{N}$ into $X$. $\blacksquare$
