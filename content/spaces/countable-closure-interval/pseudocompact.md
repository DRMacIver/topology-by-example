---
value: true
status: lean
lean: TopologyByExample.CountableClosureInterval.pseudocompactSpace
---
Let $f\colon X\to\mathbb R$ be continuous. We show that $f$ is continuous in the usual topology of $J$. As $J$ is compact, $f$ is then bounded.

Let $x\in J$ and $\varepsilon>0$. There are an open neighbourhood $U$ of $x$ in $J$ and a countable set $C$ with $|f(z)-f(x)|<\varepsilon/2$ for all $z\in U\setminus C$. Let $y\in U$. There are an open neighbourhood $V$ of $y$ in $J$ and a countable set $C'$ with $|f(z)-f(y)|<\varepsilon/2$ for all $z\in V\setminus C'$. The set $U\cap V$ is uncountable, so it contains a point $z\notin C\cup C'$. Hence $|f(y)-f(x)|<\varepsilon$ for every $y\in U$. $\blacksquare$
