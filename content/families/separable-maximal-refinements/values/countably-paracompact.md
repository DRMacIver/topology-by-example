---
property: countably-paracompact
value: false
status: lean
when: [escaping]
lean: TopologyByExample.SeparableRefinement.not_countablyParacompactSpace
---
By assumption there are different points $q_0,q_1,\dots$ of $X\setminus D$ such that $F_n=\{q_k:k\ge n\}$ is dense in $X$ for every $n$. The sets $F_n$ are members of $\mathcal M$, so by the [basic properties](../../../glossary/maximal-codense-ideal.md) of refinements they are closed in $X_{\mathcal M}$. We have $F_0\supseteq F_1\supseteq\cdots$ and $\bigcap_nF_n=\emptyset$. Suppose that $X_{\mathcal M}$ is countably paracompact. Then [there are open sets $G_n\supseteq F_n$ with $\bigcap_n\overline{G_n}=\emptyset$](../../../theorems/countably-paracompact-decreasing-closed-sets.md). We show that every $G_n$ is dense in $X_{\mathcal M}$, which is a contradiction because $X$ is not empty.

A nonempty open subset of $X_{\mathcal M}$ contains a set $U\setminus E$ with $U$ nonempty and open in $X$ and $E\in\mathcal M$. The set $U$ contains a point $q\in F_n$. There are an open subset $U'$ of $X$ with $q\in U'$ and $E'\in\mathcal M$ with $U'\setminus E'\subseteq G_n$. The open set $U\cap U'$ is not empty, so it is not contained in $E\cup E'$. Hence $U\setminus E$ meets $G_n$. $\blacksquare$
