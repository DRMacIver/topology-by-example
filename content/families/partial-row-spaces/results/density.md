---
name: 'Cofinality bounds the density'
order: 4
when: [dense]
status: lean
lean: TopologyByExample.InitialRows.density_ge
---
## Statement

If $D$ is dense in $2^L$, then
$d(X(L,D))\ge\operatorname{cf} L$.

## Proof

For each $i\in L$, the window requiring $0$ at $i$ is
[nonempty](windows.md). A dense set must meet it, hence must contain
a prefix of length greater than $i$. Its set of lengths is therefore
[cofinal](../../../glossary/ordinal-and-cofinality.md) in $L$. $\blacksquare$
