---
name: 'Hitting after stretching'
order: 21
status: lean
lean: TopologyByExample.GammaTowers.Chain.stretch_hits
---
## Statement

The [stretched chain](stretch.md) is hitting if and only if
the original chain is hitting.

## Proof

*From the original chain.* The block starts $D_{i,0}$
are the preimages of $C_i$ under the finite-to-one map $q$.
The image of any infinite set meets some $C_i$ infinitely,
so the original set meets $D_{i,0}$ infinitely.

*To the original chain.* Take an infinite $S\subseteq\mathbb N$.
The preimage $q^{-1}(S)$ is infinite by surjectivity. If it
meets $D_{i,m}$ infinitely, it also meets $D_{i+1,0}$ infinitely
by almost inclusion. Its intersection with that block start
has infinite image in $S\cap C_{i+1}$. $\blacksquare$
