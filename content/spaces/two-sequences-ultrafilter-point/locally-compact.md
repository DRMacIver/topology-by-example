---
value: false
status: lean
lean: TopologyByExample.UltrafilterCollapse.not_locallyCompactSpace
---
*Compact sets omitting $q$.* Let $K\subseteq X$ be compact with $q\notin K$. We show that $K\cap A$ is finite. Otherwise
there is $G\in\mathcal U$ such that $a_n\in K$ for infinitely many $n\notin G$. The open set
$\{p\}\cup B\cup\{a_n:n\in G\}$ and the singletons of the isolated points cover $K$, but no finite subfamily does.

*Neighbourhoods of $p$.* The set $X\setminus\{q\}$ is an open set containing $p$. Suppose that it contains a compact
neighbourhood $K$ of $p$. Then $\{n:a_n\in K\}$ belongs to $\mathcal U$, so it is infinite, a contradiction.
$\blacksquare$
