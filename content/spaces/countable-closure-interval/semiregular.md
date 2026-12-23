---
value: false
status: lean
lean: TopologyByExample.CountableClosureInterval.not_semiregular
---
Let $C=\{\frac1{n+1}:n\in\mathbb N\}$. The set $C\cup\{0\}$ is countable and closed in $J$. So $W=X\setminus C$ is an open
neighbourhood of $0$ in $X$. Suppose that $V$ is a regular open set of $X$ with $0\in V\subseteq W$. There are a set
$U\ni0$ that is open in $J$ and a countable closed subset $D$ of $J$ with $U\setminus D\subseteq V$.

We show that $U\subseteq\overline V$, where the closure is taken in $X$. Let $x\in U$, and let $O$ be a neighbourhood of
$x$ in $X$. There are a set $U'\ni x$ that is open in $J$ and a countable set $D'$ with $U'\setminus D'\subseteq O$. The
set $U\cap U'$ is nonempty and open in $J$, so it is uncountable. Hence $(U\cap U')\setminus(D\cup D')$ is nonempty, and
$O$ meets $V$.

The set $U$ is open in $X$, so $U\subseteq\operatorname{int}\overline V=V\subseteq W$. But $U$ contains points of $C$.
This is a contradiction. $\blacksquare$
