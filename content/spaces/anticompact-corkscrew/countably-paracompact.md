---
value: false
status: lean
lean: TopologyByExample.AnticompactCorkscrew.not_countablyParacompactSpace
---
As $\aleph_1\cdot\aleph_0=\aleph_1$, there is a function $f\colon I_1\to\mathbb N$ that takes every value uncountably often. Consider the copy of $P$ along one edge of the graph, and let $T_n$ be the set of the points $(\alpha,\infty_2)$ of its top edge with $f(\alpha)\ge n$. Every set of points of a single top edge is closed, so the sets $T_n$ are closed. They are decreasing and $\bigcap_nT_n=\varnothing$. If the space were countably paracompact, there would be open sets $G_n\supseteq T_n$ with $\bigcap_n\overline{G_n}=\varnothing$, by the theorem on [decreasing closed sets in countably paracompact spaces](../../theorems/countably-paracompact-decreasing-closed-sets.md). We show that this is impossible.

For $f(\alpha)\ge n$ let $B_{n,\alpha}\subseteq I_2$ be a set of cardinality at most $\# I_1$ such that $(\alpha,\beta)\in G_n$ for all $\beta\in I_2\setminus B_{n,\alpha}$. The union of all these sets has cardinality at most $\# I_1$, so there is $\beta\in I_2$ outside all of them. Every neighbourhood of the point $(\infty_1,\beta)$ contains $(\alpha,\beta)$ for all but countably many $\alpha$. For every $n$ there are uncountably many $\alpha$ with $f(\alpha)\ge n$, and $(\alpha,\beta)\in G_n$ for all of them. So $(\infty_1,\beta)\in\overline{G_n}$ for every $n$. $\blacksquare$
