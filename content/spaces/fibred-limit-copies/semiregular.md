---
value: true
status: lean
lean: inferInstance
---
Let $E$ be the set of all points $(\ell_{y,a},n)$. These points are isolated. We show that for every open $U\subseteq X$
and every $x\in U$ there is an open $M$ with $x\in M\subseteq U$ and $X\setminus U\subseteq\overline{E\setminus M}$. Then
$\operatorname{int}\overline M$ is a regular open set containing $x$. It is contained in $U$. Indeed, otherwise the open
set $\operatorname{int}\overline M$ contains a point of $\overline{E\setminus M}$ and hence a point of $E\setminus M$. But
an isolated point of $\overline M$ belongs to $M$.

*Small neighbourhoods of points of $J$.* Fix a countably infinite set $Q\subseteq J$. Let $W\subseteq S$ be open and
$y\in W\cap J$. Choose $V$ and $C$ for $W$ and $y$ as in the definition of the topology, and let $N\subseteq L_y$ be
countably infinite. Let $B(y,W)$ consist of $y$, of $(L_y\cap W)\setminus N$ and of all $F_z$ with
$z\in V\setminus(C\cup Q)$ and $z\ne y$. This is an open neighbourhood of $y$ contained in $W$. It does not contain $N$. If
$z\ne y$ and $B(y,W)$ meets $F_z$, then $F_z\subseteq W$ and $z\notin Q$.

*Closures.* Let $G$ be a set of isolated points of $S$. By the definition of the topology $y\in\overline G$ if
$L_y\setminus G$ is countable, or if $G$ meets $F_z$ in cocountably many points of $L_z$ for all but countably many $z$.
Moreover $t_y\in\overline G$ if $L_y\cap G$ is infinite, and $\infty\in\overline G$ if $G$ meets infinitely many fibres.

*Points of the copies.* Let $W\subseteq S$ be open and $x\in W$. We find an open $M\subseteq S$ with $x\in M\subseteq W$
such that every $c\in S\setminus W$ is in the closure of the set $G$ of all isolated points of $S$ outside $M$. This is
clear if $c$ is isolated.

- Let $x=y\in J$ and $M=B(y,W)$. If $c\in F_z$ with $z\ne y$, then $F_z\not\subseteq W$, so $L_z\cap M=\varnothing$ and
  $c\in\overline G$. The point $t_y$ is in $\overline G$ since $N\subseteq G$. The point $\infty$ is in $\overline G$ since
  $L_z\subseteq G$ for all $z\in Q\setminus\{y\}$.
- Let $x=\ell_{y,a}$ and $M=\{x\}$. Then $G$ contains all isolated points except one, and $\overline G\supseteq S\setminus M$.
- Let $x=t_y$ and $M=W\cap(\{t_y\}\cup L_y)$. Then $L_z\subseteq G$ for all $z\ne y$. So $\overline G$ contains $\infty$,
  all points of $J$ and all $t_z$ with $z\ne y$.
- Let $x=\infty$, and let $M$ consist of $\infty$ and all $F_z$ with $F_z\subseteq W$. This set is open, since only finitely
  many fibres are missing. If $c\in F_z\setminus W$, then $L_z\subseteq G$ and $c\in\overline G$.

Now let $U\subseteq X$ be open and $(x,n)\in U$. Take $M$ for $x$ and $W=U_n$. Then $M\times\{n\}$ has the required
property for $U$. For the points of $S\times\{n\}$ this was just shown. The points of the other copies are in the closure
of the isolated points of their copy. Every neighbourhood of $p$ contains isolated points of all but finitely many copies.

*The point $p$.* Let $p\in U$. For each $y\in J$ there are an open neighbourhood $W_y$ of $y$ in $S$ and an $m_y$ with
$W_y\subseteq U_n$ for all $n\ge m_y$. Let $B_y=B(y,W_y)$, and let $M$ consist of $p$ and of all $(x,n)$ for which there is
a $y$ with $n\ge m_y$ and $x\in B_y$. This set is open and contained in $U$.

Let $(c,n)\notin U$. The set $M_n$ is the union of the $B_y$ with $m_y\le n$. Suppose that $B_y$ with $m_y\le n$ meets
$F_z$ for some $z\ne y$. Then $F_z\subseteq W_y\subseteq U_n$ and $z\notin Q$. We distinguish the possible positions of $c$.

- If $c$ is isolated, then $(c,n)\in E\setminus M$.
- Let $c=z\in J$. Then no $B_y$ with $m_y\le n$ and $y\ne z$ meets $F_z$, because $z\notin U_n$. Also $m_z>n$, because
  $z\in W_z$. So $L_z\cap M_n=\varnothing$, and $(c,n)\in\overline{E\setminus M}$.
- Let $c=t_z$. As before, no $B_y$ with $m_y\le n$ and $y\ne z$ meets $F_z$. So $L_z\cap M_n\subseteq B_z$, and
  $L_z\setminus M_n$ is infinite. So $(c,n)\in\overline{E\setminus M}$.
- Let $c=\infty$. If $z\in Q$, then again $L_z\cap M_n\subseteq B_z$, so $L_z\not\subseteq M_n$. As $Q$ is infinite,
  $(c,n)\in\overline{E\setminus M}$. $\blacksquare$
