---
name: Products of almost Lindelöf spaces with quasi-H-closed spaces
kind: transfer
operator: product
clauses:
  - [~arg1.almost-lindelof, ~arg2.quasi-h-closed, result.almost-lindelof]
exchange: true
status: lean
lean: TopologyByExample.AlmostLindelofSpace.prod_quasiHClosed
---
## Statement

The product of an [almost Lindelöf](../properties/almost-lindelof.md) space and a
[quasi-H-closed](../properties/quasi-h-closed.md) space is almost Lindelöf, in either order.

## Proof

Let $X$ be almost Lindelöf and $Y$ quasi-H-closed.
Given an open cover of $X\times Y$, the [closed tube lemma](quasi-h-closed-tubes.md)
gives for each $x\in X$ an open neighbourhood $W_x$ of $x$ and a finite family of cover members
whose closures cover $\overline{W_x}\times Y$.
Choose countably many $W_x$ whose closures cover $X$.
The corresponding finite families together form a countable selection whose closures cover $X\times Y$. The homeomorphism exchanging the factors gives the other order. $\blacksquare$
