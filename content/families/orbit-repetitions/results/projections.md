---
name: 'Open projections'
status: lean
lean: TopologyByExample.OrbitRepetition.open_project
order: 2
---
## Statement

Every coordinate projection $p_i:R(X)\to X$ is open.

## Proof

For $x\in R(X)$ write $s_i^x(a)$ for $x$ with entry $i$ replaced by $a$.
This finite change preserves membership in $R(X)$ and $s_i^x$ is
continuous in $a$ by its coordinate maps. If $U$ is open and $x\in U$,
then $(s_i^x)^{-1}(U)$ is an open neighbourhood of $x_i$ contained
in $p_i(U)$, since $p_i s_i^x$ is the identity. $\blacksquare$
