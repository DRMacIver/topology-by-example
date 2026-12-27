---
name: 'Pseudocompactness with a weakly compact-bounded factor'
kind: transfer
operator: product
clauses:
  - [~arg1.pseudocompact, ~arg2.weakly-compact-bounded, result.pseudocompact]
exchange: true
status: lean
lean: TopologyByExample.WeaklyCompactBoundedSpace.prod_pseudocompact
---
## Statement

If $X$ is [pseudocompact](../properties/pseudocompact.md) and $Y$ is
[weakly compact-bounded](../properties/weakly-compact-bounded.md),
then $X\times Y$ is pseudocompact.
The same holds with the factors exchanged.

## Proof

Suppose a continuous $f:X\times Y\to\mathbb R$ is unbounded.
Then $W_n=\{z:|f(z)|>n\}$ are nonempty open sets.
There is a [compact $K\subseteq Y$](weakly-compact-bounded-subproducts.md)
such that $X\times K$ meets infinitely many $W_n$. Hence $f$ is unbounded
on this subproduct, contrary to
[pseudocompactness of $X\times K$](product-pseudocompact-compact-factor.md). $\blacksquare$
