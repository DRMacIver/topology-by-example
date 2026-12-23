---
value: true
status: lean
lean: instance
---
We show that each point of an open set $U$ has an open and closed neighbourhood contained in $U$. For a branch take the
singleton. It is open, and it is closed because $X$ is [Hausdorff](t2.md).

Let $t\in U$ be a node. There is a countable set $S$ of ordinals such that $[t\alpha]\subseteq U$ for $\alpha\notin S$.
All sets $[t\alpha]$ are [open and closed](index.md). As $X$ is a [P-space](p-space.md), the union
$\bigcup_{\alpha\in S}[t\alpha]$ is closed, and it is open. So $[t]\setminus\bigcup_{\alpha\in S}[t\alpha]$ is an open and
closed neighbourhood of $t$. Each of its other points belongs to $[t\alpha]$ for some $\alpha\notin S$, so it is contained
in $U$. $\blacksquare$
