---
value: true
status: lean
lean: TopologyByExample.BucketHandle.BetaCopyRefinement.countablyMetacompactSpace
---
Let $F_0\supseteq F_1\supseteq\cdots$ be closed subsets of $Y$ with $\bigcap_nF_n=\emptyset$. By (1) of the [description of the space](index.md) the set $H$ is compact in $Y$. So there is an $N$ with $F_N\cap H=\emptyset$. Let $E_n$ be the sets from (4). They form an increasing sequence. For $n<N$ let $G_n=\beta P$, and for $n\ge N$ let $G_n=F_n\cup(\beta P\setminus(H\cup E_n))$. For $n\ge N$ the set $G_n$ is disjoint from $H$. So it is a neighbourhood in $Y$ of each of its points, because $H\cup E_n\in\mathcal M$ and $\mathcal J_x=\mathcal M$ for $x\notin H$. Hence all sets $G_n$ are open. Let $x\in\beta P$. There are $k$ with $x\in E_k$ and $m$ with $x\notin F_m$. For $n=\max\{N,k,m\}$ we have $x\in E_n$ and $x\notin F_n$, so $x\notin G_n$. Hence $\bigcap_nG_n=\emptyset$. By the theorem on [open envelopes](../../theorems/countably-metacompact-open-envelopes-converse.md), the space is countably metacompact. $\blacksquare$
