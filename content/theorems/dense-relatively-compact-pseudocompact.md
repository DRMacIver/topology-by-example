---
name: A dense relatively compact set implies pseudocompactness
kind: general
concerns:
  properties: [sigma-relatively-compact, pseudocompact]
status: lean
lean: TopologyByExample.LevelRefinement.pseudocompact_of_dense_relative
---
## Statement

Suppose $D$ is dense in $X$ and every open cover of $X$ has a
finite subfamily covering $D$. Then $X$ is pseudocompact.

## Proof

Let $f:X\to\mathbb R$ be continuous. The inverse images of the
intervals $(-n,n)$, $n\geq 1$, cover $X$. Finitely many cover $D$,
so $f[D]\subseteq [-N,N]$ for some $N$. This closed interval
contains $\overline{f[D]}$, hence contains $f[X]$ by density. $\blacksquare$
