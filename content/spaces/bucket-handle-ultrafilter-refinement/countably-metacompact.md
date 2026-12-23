---
value: false
status: lean
lean: TopologyByExample.BucketHandle.Tower.TowerRefinement.not_countablyMetacompactSpace
---
For $n\in\mathbb N$ let $F_n$ be the set of all points $t_{s,k}$ with $(s,k)\in I$ and $k\ge n$. By (2) of the [description of the space](index.md) the sets $F_n$ are closed in $Y$. We have $F_0\supseteq F_1\supseteq\cdots$, and $\bigcap_nF_n=\emptyset$ because the points $t_{s,k}$ are different. Suppose that $Y$ is countably metacompact. Then [there are open subsets $O_n\supseteq F_n$ of $Y$ with $\bigcap_nO_n=\emptyset$](../../theorems/countably-metacompact-decreasing-closed-sets.md).

The uncountable set $G$ is the union of the sets $G\setminus O_n$. So there is an $n$ for which $G\setminus O_n$ is uncountable. Let $s$ be a sequence whose terms form a dense subset of $G\setminus O_n$ in the topology of $B$. The closure $\overline s$ in $B$ contains $G\setminus O_n$, so it is uncountable, and $i=(s,n)$ is in $I$. Since $t_i\in F_n\subseteq O_n$, there are an open subset $U$ of $B$ with $t_i\in U$ and a set $E\in\mathcal M\setminus\mathcal U_i$ with $U\setminus E\subseteq O_n$. The sets $U$, $B\setminus E$ and $\{s_m:m\in\mathbb N\}$ are in $\mathcal U_i$. So some term $s_m$ is in $U\setminus E\subseteq O_n$. This is a contradiction, because the terms of $s$ are in $G\setminus O_n$. $\blacksquare$
