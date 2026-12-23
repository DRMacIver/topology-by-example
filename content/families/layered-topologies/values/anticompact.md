---
property: anticompact
value: true
status: lean
lean: TopologyByExample.Layered.value_anticompact
---
Let $E\subseteq X_\ell$ be compact and suppose that $E$ is infinite. There are $s,t\in P$ with $t\not\le s$. The set $E$ is also compact, hence closed, in $X$. It therefore contains an
accumulation point $e$ of itself with $\ell(e)=t$.

For each closed neighbourhood $N$ of $e$ in $X$ the set $E\cap N$ is infinite, so it has an accumulation point in $X_s$, and that point lies in $E\cap N$. It is different from $e$, because $s\ne t$. Hence $e$ is
an accumulation point of $E\cap X_s$ in $X$. In particular $E\cap X_s$ is infinite.

For $y\in E\cap X_t$ choose the neighbourhood $X_{\ge t}$ of $y$. For $y\in E\setminus X_t$ we have $y\ne e$, and we choose $U_y\cap X_{\ge\ell(y)}$ with $U_y$ open in $X$ and $e\notin\overline{U_y}$.
Finitely many of these neighbourhoods cover $E$. The complement $V$ of the finitely many closures $\overline{U_y}$ which occur is an open neighbourhood of $e$ in $X$, so $E\cap V\subseteq X_{\ge t}$. But $E\cap V$ contains a point of $X_s$, and
$t\not\le s$. This is a contradiction. $\blacksquare$
