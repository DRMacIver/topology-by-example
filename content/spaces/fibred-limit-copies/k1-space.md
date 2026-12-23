---
value: false
status: lean
lean: TopologyByExample.FibredLimitCopies.not_compactlyCoherentSpace
---
For $n\in\mathbb N$ let $I_n=[\frac1{n+2},\frac1{n+1}]\subseteq J$, and let $R_n$ be the complement in $S$ of
$\bigcup_{y\in J\setminus I_n}F_y$. As $J\setminus I_n$ is Euclidean open, $R_n$ is closed in $S$. Moreover
$R_n\cap J=I_n$. Let $A=\bigcup_nR_n\times\{n\}$. Then $p\notin A$.

*Traces on compact sets.* Let $K\subseteq X$ be compact. We show that $A\cap K$ is closed in $K$. By the
[theorem on compact sets](../../theorems/copies-with-limit-compact-sets.md) there are an $m$ and a finite $F\subseteq J$
such that $(x,n)\in K$ with $n\ge m$ implies $x\in F$. Each $y\in F$ belongs to only finitely many $I_n$. So there is an
$m'$ with $A\cap K\subseteq S\times\{0,\dots,m'\}$. The set $A\cap(S\times\{0,\dots,m'\})$ is closed in $X$.

*The set $A$ is not closed.* Let $U$ be a neighbourhood of $p$. There are a neighbourhood $N$ of $0\in J$ in $S$ and an
$m$ with $N\times\{n\}\subseteq U$ for all $n\ge m$. The set $N$ contains all but countably many points of $[0,\varepsilon)$
for some $\varepsilon>0$. For large $n$ the uncountable interval $I_n$ lies in $[0,\varepsilon)$, so $N\cap I_n$ is
nonempty and $U$ meets $A$. Hence $p\in\overline A\setminus A$. $\blacksquare$
