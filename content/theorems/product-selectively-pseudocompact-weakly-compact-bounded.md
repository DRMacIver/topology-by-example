---
name: 'Selective pseudocompactness with a weakly compact-bounded factor'
kind: transfer
operator: product
clauses:
  - [~arg1.selectively-pseudocompact, ~arg2.weakly-compact-bounded, result.selectively-pseudocompact]
exchange: true
status: lean
lean: TopologyByExample.WeaklyCompactBoundedSpace.prod_selectivelyPseudocompact
---
## Statement

If $X$ is [selectively pseudocompact](../properties/selectively-pseudocompact.md)
and $Y$ is [weakly compact-bounded](../properties/weakly-compact-bounded.md),
then $X\times Y$ is selectively pseudocompact.
The same holds with the factors exchanged.

## Proof

Given a sequence of nonempty open sets, pass to a subsequence meeting
[$X\times K$ with $K$ compact](weakly-compact-bounded-subproducts.md).
The set $K$ is [ω-bounded](compact-implies-omega-bounded.md)
and hence [totally countably compact](omega-bounded-implies-totally-countably-compact.md).
Thus $X\times K$ is [selectively pseudocompact](product-selectively-pseudocompact-totally-countably-compact.md).
Choose points in the traces on this subproduct with a cluster point there.
It remains a cluster point in the product after filling in the missing
choices arbitrarily. $\blacksquare$
