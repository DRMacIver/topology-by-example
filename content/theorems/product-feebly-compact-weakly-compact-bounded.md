---
name: 'Feeble compactness with a weakly compact-bounded factor'
kind: transfer
operator: product
clauses:
  - [~arg1.feebly-compact, ~arg2.weakly-compact-bounded, result.feebly-compact]
exchange: true
status: lean
lean: TopologyByExample.WeaklyCompactBoundedSpace.prod_feeblyCompact
---
## Statement

If $X$ is [feebly compact](../properties/feebly-compact.md) and $Y$ is
[weakly compact-bounded](../properties/weakly-compact-bounded.md),
then $X\times Y$ is feebly compact.
The same holds with the factors exchanged.

## Proof

For any sequence of nonempty open sets in the product, choose a
[compact set $K\subseteq Y$](weakly-compact-bounded-subproducts.md)
such that a subsequence meets $X\times K$. This subproduct is
[feebly compact](product-feebly-compact-quasi-h-closed.md)
since $K$ is [quasi-H-closed](compact-implies-quasi-h-closed.md).
Take a point in the subproduct every neighbourhood of which meets
infinitely many terms of the restricted subsequence. Every neighbourhood
in the full product restricts to such a neighbourhood, so the point also
works for the original sequence. $\blacksquare$
