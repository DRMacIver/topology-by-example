---
name: 'Connectedness'
status: lean
lean: TopologyByExample.OrbitRepetition.connected_iff
order: 13
---
## Statement

The space $R(X)$ is connected if and only if $X$ is connected.

## Proof

*From the factor.* More generally, consider
$B=R(X)\cap\prod_i B_i$ with each $B_i$ connected. If $B$ is empty
there is nothing to show. Otherwise choose $x\in B$. The
[truncations](density.md) based at $x$ map $\prod_i B_i$ continuously
into $B$. Each image is connected and contains $x$, so their union
is connected. This union is dense in $B$ because $T_n(y)\to y$ for
every $y\in B$. Hence $B$ is connected. Take $B_i=X$ for every $i$.

*To the factor.* Project onto $X$ by the continuous surjection $p_0$. $\blacksquare$
