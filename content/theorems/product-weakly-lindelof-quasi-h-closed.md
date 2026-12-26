---
name: Products of weakly Lindelöf spaces with quasi-H-closed spaces
kind: transfer
operator: product
clauses:
  - [~arg1.weakly-lindelof, ~arg2.quasi-h-closed, result.weakly-lindelof]
exchange: true
status: lean
lean: TopologyByExample.WeaklyLindelofSpace.prod_quasiHClosed
lean_proof: fun _ ↦ TopologyByExample.WeaklyLindelofSpace.prod_quasiHClosed
---
## Statement

The product of a [weakly Lindelöf](../properties/weakly-lindelof.md) space and a
[quasi-H-closed](../properties/quasi-h-closed.md) space is weakly Lindelöf, in either order.

## Proof

Let $X$ be weakly Lindelöf and $Y$ quasi-H-closed.
Given an open cover of $X\times Y$, the [closed tube lemma](quasi-h-closed-tubes.md)
gives for each $x\in X$ an open neighbourhood $W_x$ of $x$ and a finite family of cover members
whose closures cover $\overline{W_x}\times Y$.
Choose countably many $W_x$ with dense union $D$ in $X$.
The corresponding finite families together form a countable selection.
The closure of its union contains $D\times Y$, hence is the whole product. The homeomorphism exchanging the factors gives the other order. $\blacksquare$
