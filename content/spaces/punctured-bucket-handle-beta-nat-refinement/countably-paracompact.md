---
value: false
status: lean
lean: TopologyByExample.BucketHandle.BetaCopyRefinement.not_countablyParacompactSpace
---
Let $q_0,q_1,\dots$ be as in (3) of the [description of the space](index.md). The sets $F_n=\{q_k:k\ge n\}$ are members of $\mathcal M$ and disjoint from $H$. By (2) they are closed in $Y$. We have $F_0\supseteq F_1\supseteq\cdots$ and $\bigcap_nF_n=\emptyset$. Suppose that $Y$ is countably paracompact. Then [there are open sets $G_n\supseteq F_n$ with $\bigcap_n\overline{G_n}=\emptyset$](../../theorems/countably-paracompact-decreasing-closed-sets.md). We show that every $G_n$ is dense in $Y$, which is a contradiction.

A nonempty open subset of $Y$ contains a set $U\setminus E$ with $U$ nonempty and open in $\beta P$ and $E\in\mathcal M$. The set $U$ contains a point $q\in F_n$. There are an open subset $U'$ of $\beta P$ with $q\in U'$ and $E'\in\mathcal M$ with $U'\setminus E'\subseteq G_n$. The open set $U\cap U'$ is not empty, so it is not contained in $E\cup E'$. Hence $U\setminus E$ meets $G_n$. $\blacksquare$
