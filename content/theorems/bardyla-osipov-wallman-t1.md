---
name: 'The Wallman extension $W_\kappa(H)$ has closed singletons'
kind: general
status: lean
lean: TopologyByExample.BardylaOsipov.Wallman.instT1Space
concerns:
  properties: [t1]
---
## Statement

For every space $H$ and every cardinal $\kappa$, the [Wallman extension](bardyla-osipov-wallman-pieces.md) $W_\kappa(H)$ is [T₁](../properties/t1.md).

## Proof

A maximal centred family $p$ is the only point of $W_\kappa(H)$ containing every member of $p$. Hence $\{p\}=\bigcap_{F\in p}[F]$, an intersection of [closed sets](bardyla-osipov-wallman-pieces.md). $\blacksquare$
