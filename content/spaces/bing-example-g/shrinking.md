---
value: true
status: lean
lean: TopologyByExample.BingExampleG.shrinkingSpace
---
The space is normal. Its non-isolated points are the principal points, which form a closed discrete set $N$: the
basic neighbourhood of a principal point that fixes the value at the corresponding singleton meets $N$ only in that
point, so $N$ is discrete, and the complement of $N$ consists of isolated points, so $N$ is closed. In particular
every subset of $N$ is closed.

Let $\mathcal U$ be an open cover and choose $U(x)\in\mathcal U$ containing $x$ for each $x$. For $U\in\mathcal U$ the
set $N_U=\{x\in N:U(x)=U\}$ is closed and lies in $U$, so by normality there is an open $V_U$ with
$N_U\subseteq V_U\subseteq\overline{V_U}\subseteq U$. The set $R=X\setminus\bigcup_UV_U$ is closed and consists of
isolated points, and every subset of $R$ is closed, since a limit point of such a subset would lie in $N$, which is
covered by the open set $\bigcup_UV_U$ missing $R$. Put $W_U=V_U\cup\{r\in R:U(r)=U\}$. This set is open, since
the added points are isolated, its closure is $\overline{V_U}\cup\{r\in R:U(r)=U\}\subseteq U$, and the sets $W_U$
cover $X$. Hence every open cover has an open shrinking with closures inside the original sets. $\blacksquare$
