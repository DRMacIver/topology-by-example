---
value: false
status: lean
lean: TopologyByExample.IsolatedLimitCopies.not_compactlyCoherentSpace
---
For $n\in\mathbb N$ let $R_n\subseteq S$ consist of $\infty$ and the points $x\in J$ with
$\frac1{n+2}\le x\le\frac1{n+1}$. This set is closed in $S$. Let $A=\bigcup_nR_n\times\{n\}$.

*The set $A$ is not closed.* We show that $p\in\overline A$. Let $U$ be an open set containing $p$. There are a
neighbourhood $N$ of $0\in J$ in $S$ and an $m$ with $N\times\{n\}\subseteq U$ for $n\ge m$. All but countably many
points of some interval $[0,\varepsilon)$ belong to $N$. For large $n$ this interval contains the uncountable set
$[\frac1{n+2},\frac1{n+1}]$, so $N$ meets $R_n$ and $U$ meets $A$.

*Its traces on compact sets are closed.* Let $C\subseteq X$ be compact. By the
[theorem on compact sets](../../theorems/copies-with-limit-compact-sets.md) there are an $m$ and a finite
$F\subseteq Z$ such that $(x,n)\in C$ with $n\ge m$ implies $x\in F$. Each point of $F$ belongs to $R_n$ for at most
two $n$. So there is an $M$ with $A\cap C\subseteq S\times\{0,\dots,M\}$. The set $\bigcup_{n\le M}R_n\times\{n\}$ is
closed in $X$, and its intersection with $C$ is $A\cap C$. $\blacksquare$
