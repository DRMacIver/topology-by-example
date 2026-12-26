---
name: The Luzin set on the sphere
status: lean
lean: TopologyByExample.FilippovSphere.isLuzinSet_luzin
---
## Statement

The image $j(L)$ is a Luzin subset of $S^2$.

## Proof

It is uncountable by injectivity of $j$. The trace of a nowhere dense set on an open subspace is nowhere dense in that subspace. Hence for any meagre $M\subset S^2$ the set $j^{-1}(M)$ is meagre in $D$. Its intersection with $L$ is countable, and its image under $j$ is $M\cap j(L)$. $\blacksquare$
