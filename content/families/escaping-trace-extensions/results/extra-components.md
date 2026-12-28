---
name: 'The additional components are singletons'
order: 41
status: lean
lean: TopologyByExample.EscapingTraces.Data.outsider
---
## Statement

For every point of $Y\setminus X$, the connected component and
the path component are both singletons.

## Proof

An integer forms a clopen singleton. Each $z_i$ lies in the
[clopen tails](tails.md) $T(i,k)$, whose intersection over $k$
is $\{z_i\}$. Any connected subset containing one of these
points lies in every clopen neighbourhood of the point. This
applies to paths as well. $\blacksquare$
