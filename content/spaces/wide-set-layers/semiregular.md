---
value: true
status: lean
lean: TopologyByExample.WideSetLayers.semiregularSpace
---
Let $W$ be an open set and $p\in W$. We find an open set $V$ with $p\in V$ and $R=\operatorname{int}\overline V\subseteq W$. Then $R$ is a regular open neighbourhood of $p$ in
$W$.

*Points of the cube.* Let $p=x\in C$. Choose a finite set $F\subseteq\Gamma$ with $[x|F]\subseteq W$. By (7) in the description there is $f\in\Phi$ such that
$f(m)$ is the set of all $i$ with $P_{(m,i)}\cap[x|F]\ne\varnothing$ and $q_{(m,i)}\notin W$. Let $G=[x|F\cup\{f\}]$ and $V=W\cap G^{*}$. Since $G$ is clopen in $C$, the open sets
$G^{*}$ and $(C\setminus G)^{*}$ are disjoint, so $\overline V\cap C\subseteq G\subseteq W$.

Suppose that $q_d\in R\setminus W$. Then $R$ meets every nonempty relatively open subset of $P_d$, and $R\cap C\subseteq G$. So $P_d$ meets $G$, and therefore $f\in\Gamma_d$. Hence
$\{w\in P_d:w(f)\ne x(f)\}$ is a nonempty relatively open subset of $P_d$. It is disjoint from $G$, a contradiction.

*New points: the set $V$.* Let $p=q_d$. The set $B=\rho(P_d\setminus W)$ is countable, and it is compact. For $n\in\mathbb N$ let $Q_n$ be the set of all
$\beta\in\{0,1\}^{\mathbb N}\setminus B$ such that $n$ is the least number for which no element of $B$ agrees with $\beta$ in the first $n$ letters. The sets $Q_n$ are clopen, and they form a partition of
$\{0,1\}^{\mathbb N}\setminus B$. The compact set $P_d\cap\rho^{-1}(Q_n)$ is contained in $W$, and $P_d$ is the intersection of the sets $[a_d|F]$ for the finite sets
$F\subseteq\Gamma\setminus\Gamma_d$. So there is such a set $F_n$ for which the clopen set
$$
G_n=[a_d|F_n]\cap\rho^{-1}(Q_n)
$$
is contained in $W$. By (7) there is $f_n\in\Phi$ such that $f_n(m)$ contains all $i$ with $P_{(m,i)}\cap G_n\ne\varnothing$ and $q_{(m,i)}\notin W$. Since $q_d\in W$, we can choose
$f_n$ such that $f_n\notin\Gamma_d$, and by adding a number to one of the sets $f_n(m)$ we also achieve that $f_n\ne g_j$ for all $j$. Let
$F_n'=F_n\cup\{f_n\}\cup\{0,\dots,n\}$, which is a finite subset of $\Gamma\setminus\Gamma_d$, and let
$$
G_n'=[a_d|F_n']\cap\rho^{-1}(Q_n),\qquad O=\bigcup_nG_n',\qquad V=\{q_d\}\cup(W\cap O^{*}).
$$
If $z\in P_d$ and $\rho(z)\notin B$, then $z\in G_n'\subseteq W$ for some $n$. So $P_d\setminus V$ is small, and $V$ is open.

*New points: $R\cap C\subseteq O$.* First let $z\in\overline V\cap C$ with $\rho(z)\in Q_n$. The set $N=\rho^{-1}(Q_n)\setminus G_n'$ is open, and it is disjoint from $O$ and hence from $V$. A nonempty
open set contains a point of $C$, so $N^{*}\cap V=\varnothing$, and $z\notin N$. This shows that $z\in G_n'$.

Now let $z\in R\cap C$, and suppose that $\rho(z)\in B$. Choose a finite set $E\subseteq\Gamma$ with $[z|E]\subseteq R$, and $j\in\mathbb N\setminus E$. There is $v\in[z|E]$ with
$v(j)\ne a_d(j)$ such that $\rho(v)$ agrees with $\rho(z)$ in the first $j+1$ letters and $\rho(v)\notin B$, because the letters of $\rho(v)$ are arbitrary from some place on and $B$ is
countable. Let $\rho(v)\in Q_n$. Then $n>j$, since $\rho(z)\in B$. By the first part $v\in G_n'$, and since $j\in F_n'$, this gives $v(j)=a_d(j)$, a contradiction. So $\rho(z)\in Q_n$ for some $n$, and $z\in G_n'$.

*New points: $R\subseteq W$.* We have $R\cap C\subseteq O\subseteq W$. Suppose that $q_{d'}\in R\setminus W$. Then $R$ meets every nonempty relatively open subset of $P_{d'}$. In particular there are
$n$ and $v\in P_{d'}\cap G_n'$. Hence $f_n\in\Gamma_{d'}$. Let $w$ be the point with $w(f_n)\ne a_d(f_n)$ which agrees with $v$ in the other coordinates. Then $w\in P_{d'}$, and
$\rho(w)=\rho(v)\in Q_n$. So $\{u\in P_{d'}:\rho(u)\in Q_n,\ u(f_n)\ne a_d(f_n)\}$ is a nonempty relatively open subset of $P_{d'}$. It is disjoint from $O$, a contradiction. $\blacksquare$
