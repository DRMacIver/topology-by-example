---
value: true
status: lean
lean: instance
---
We show that each point of an open set $U$ has an open and closed neighbourhood contained in $U$. All sets $[t]$ are
[open and closed](index.md).

Let $t\in U$ be a node. There is a finite set $S$ of countable ordinals such that $[t\alpha]\subseteq U$ for
$\alpha\notin S$. The set $[t]\setminus\bigcup_{\alpha\in S}[t\alpha]$ is open and closed and contains $t$. Each of its
other points belongs to $[t\alpha]$ for some $\alpha\notin S$, so it is contained in $U$.

If $b_\delta\in U$ is a branch, then $[t]\subseteq U$ for some initial segment $t$ of $b_\delta$. $\blacksquare$
