---
name: Products of feebly compact spaces with quasi-H-closed spaces
kind: transfer
operator: product
clauses:
  - [~arg1.feebly-compact, ~arg2.quasi-h-closed, result.feebly-compact]
exchange: true
status: lean
lean: TopologyByExample.FeeblyCompactSpace.prod_quasiHClosed
---
## Statement

The product of a [feebly compact](../properties/feebly-compact.md) space and a
[quasi-H-closed](../properties/quasi-h-closed.md) space is feebly compact, in either order.

## Proof

Let $X$ be feebly compact and $Y$ quasi-H-closed. Given a locally finite family of open
sets in $X\times Y$, their [projections onto $X$](quasi-h-closed-locally-finite-projections.md)
form a locally finite family of open sets.
By [feeble compactness of $X$](feebly-compact-locally-finite.md) only finitely many
projections are nonempty. The same holds for the original family, so the
[local finiteness criterion](feebly-compact-local-finiteness-criterion.md) applies. The homeomorphism exchanging the factors gives the other order. $\blacksquare$
