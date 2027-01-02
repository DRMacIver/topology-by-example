---
name: 'Finite coverage by generators formed from tails of earlier sets'
kind: general
status: lean
lean: TopologyByExample.Alpha.Triple.Scheduled.bipolar
---
## Statement

On $S=\omega_2$ suppose $b,e,g$ satisfy the
[list and bound conditions](alpha-scheduled-bounds.md). On
$D=\mathbb N^2$ put $R_i=\{i\}\times\mathbb N$ and use the numbering
$$
 \nu(i,j)=
 \begin{cases}
 j^2+i & i<j,\\
 i^2+i+j & i\ge j.
 \end{cases}
$$
For $\max(i,j)=m$ the two cases list the integers from $m^2$
through $(m+1)^2-1$ once each, in increasing order of the smaller
coordinate within each case.

Take sets $P_s\subseteq D$ with $P_{b(i)}=R_i$. For each $s$
outside the base suppose that
$$
 P_s\subseteq
 \bigcup_{k\in\mathbb N}\{z\in P_{e_s(k)}\mid \nu(z)>g_s(k)\}.
$$

Write $\mathcal P=\{P_s\mid s\in S\}$. A set $A\subseteq D$
belongs to the [double orthogonal](transversal-single-ideal.md)
$\mathcal P^{\perp\perp}$ if and only if finitely many $P_s$
cover $A$.

## Proof

*Finite coverage implies membership.* A set in $\mathcal P^\perp$
meets each $P_s$ finitely, hence meets every subset of a finite
union of generators finitely.

*Failure of finite coverage gives an infinite test.* Suppose
no finite subfamily covers $A$. For each finite $F\subseteq S$
choose
$$
 z_F\in A\setminus\bigcup_{s\in F}P_s.
$$
Apply the bound condition to $h(n,F)=\nu(z_F)$. Fix the resulting
$d$ and for each $m$ choose witnesses $n_m>m$ and $F_m$.
Put $u_m=z_{F_m}$.

We prove by induction on $s$ that for every $m$,
$$
 d(s)\le n_m\quad\Longrightarrow\quad u_m\notin P_s.
$$
Suppose $d(s)\le n_m$ and $u_m\in P_s$. The choice of $z_{F_m}$
gives $s\notin F_m$. The bound condition puts $s$ outside the
base. Hence for some $k$,
$$
 u_m\in P_{e_s(k)},\qquad g_s(k)<\nu(u_m).
$$
Since $e_s(k)<s$, the induction hypothesis gives
$n_m<d(e_s(k))$. The bound condition now gives
$g_s(k)\ge h(n_m,F_m)=\nu(u_m)$, a contradiction.

Thus only indices $m<d(s)$ can give $u_m\in P_s$. In particular
the range $Z$ of the sequence belongs to $\mathcal P^\perp$.
It is infinite, since each point lies in some $R_i=P_{b(i)}$
and can therefore occur only finitely often. As $Z\subseteq A$,
this excludes $A$ from $\mathcal P^{\perp\perp}$.
$\blacksquare$
