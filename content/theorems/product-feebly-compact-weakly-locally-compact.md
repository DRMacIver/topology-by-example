---
name: 'A feebly compact product with one weakly locally compact factor'
kind: transfer
operator: product
clauses:
  - [~arg1.feebly-compact, ~arg2.feebly-compact, ~arg2.weakly-locally-compact, result.feebly-compact]
exchange: true
status: lean
lean: TopologyByExample.FeeblyCompactSpace.prod_of_weaklyLocallyCompact
---
## Statement

The product of two [feebly compact](../properties/feebly-compact.md) spaces
is feebly compact if at least one factor is
[weakly locally compact](../properties/weakly-locally-compact.md).

## Proof

Suppose $Y$ is weakly locally compact. Given nonempty open sets $U_n$
in $X\times Y$, project them onto $Y$. The projections are nonempty
and open, so some compact $K\subseteq Y$
[meets infinitely many projections](feebly-compact-weakly-locally-compact-subsequence.md).
Pass to a subsequence for which $U_n$ meets $X\times K$ at every term.

Since $K$ is compact it is quasi-H-closed. Thus $X\times K$ is
[feebly compact](product-feebly-compact-quasi-h-closed.md). A point there
whose every neighbourhood meets infinitely many of the traces
has every neighbourhood in the product meeting infinitely many of the
original sets. The other order follows by exchanging factors. $\blacksquare$
