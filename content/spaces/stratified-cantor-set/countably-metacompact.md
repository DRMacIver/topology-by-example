---
value: false
status: lean
lean: TopologyByExample.StratifiedCantor.not_countablyMetacompactSpace
---
(1) Every subset $S$ of $Q$ is closed. Let $x\notin S$. If $x\notin N$, then $C\setminus N$ is an open
neighbourhood of $x$ that misses $S$. If $x\in N\setminus Q$, then $\{y:r(y)\geq m\}$ is one, since $m$ is
maximal and $r(q)=a_q$ for $q\in Q$. If $x\in Q$, then $\{y:r(y)\geq a_x\}$ is one, since its only element
in $Q$ is $x$.

(2) If $F\subseteq Q$ is finite, then $Q\setminus F$ is dense in $N$ for the topology of $C$. Let $x\in N$. For
$n\in\mathbb N$ let $x^n$ agree with $x$ below $2n$, take the value $1$ at $2n+1$, and vanish elsewhere. Then
$x^n\in Q$ and $x^n\to x$. Each element of $F$ is eventually zero, so it differs from $x^n$ for all large $n$.

For $q\in Q$ let $U_q$ be the complement of $Q\setminus\{q\}$. By (1) these sets form a countable open cover.
Suppose that $\mathcal V$ is a point-finite open refinement. For each $q\in Q$ choose $V_q\in\mathcal V$ with
$q\in V_q$. Since $V_q$ is contained in some $U_{q'}$, we have $V_q\cap Q=\{q\}$. So the sets $V_q$ are distinct.
For each $q$ choose an open neighbourhood $O_q$ of $q$ in $C$ such that $y\in V_q$ whenever $y\in O_q$ and
$r(y)\geq a_q$.

For finite $F\subseteq Q$ let $G_F$ be the set of $x\in N\setminus F$ that lie in $O_q$ for some
$q\in Q\setminus F$. It is open in $N$ for the topology of $C$, and it contains $Q\setminus F$, so it is dense in
$N$ by (2). Since $Q$ is countable, there are only
countably many such $F$. In that topology $N$ is nonempty, compact and Hausdorff, so by the Baire category theorem there is a point $x$ in
$\bigcap_FG_F$. Taking $F=\{x\}$ if $x\in Q$ shows that $x\notin Q$. Hence $r(x)=m$. Also $x\in O_q$
for infinitely many $q\in Q$, since otherwise we could take $F$ to be the set of all such $q$. For these $q$ we have
$r(x)=m\geq a_q$, so $x\in V_q$. This contradicts the point-finiteness of $\mathcal V$. $\blacksquare$
