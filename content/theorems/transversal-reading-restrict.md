---
name: 'Making each row small in probability by excluding earlier test values'
kind: general
status: lean
lean: TopologyByExample.Alpha.Transversal.Readings.small_restricted
---
## Statement

Let $D\subseteq\mathcal P(\mathbb N)$ and let $(U_{r,d})$ be
a [coded family of clopen events](transversal-reading-levels.md)
in $D$, indexed by $r\in\mathbb N$ and $d\in\mathbb N^2$.
Suppose a [test on the grid](transversal-reading-avoid.md)
$t$ [monitors $U$](transversal-reading-monitor.md).
For any $g:\mathbb N\to\mathbb N$ put
$$
 V_{r,(n,m)}
   =U_{r,(n,m)}\setminus\bigcup_{g(r)\le i<n}U_{r,t(i)} .
$$
Then for each $r$ the array $(V_{r,(n,m)})_{n,m\in\mathbb N}$
is [small in probability](transversal-reading-schedule.md).

## Proof

Fix $r$ and $k$. Let $\mu$ be fair coin probability on
$\Omega=2^{\mathbb N}$. For $j\in\mathbb N$ put
$$
 L_j=\Omega\setminus\bigcup_{g(r)\le i<j} U_{r,t(i)} .
$$
These sets decrease with $j$. Choose $N$ with
$\mu(L_N)<\inf_j\mu(L_j)+2^{-k}$. For $i\ge\max\{N,g(r)\}$,
$$
 U_{r,t(i)}\cap L_N\subseteq L_N\setminus L_{i+1}.
$$
Thus the event on the left has probability at most
$\mu(L_N)-\mu(L_{i+1})<2^{-k}$.

Use the monitoring implication with the finite set
$F=\{t(i)\mid g(r)\le i<N\}$, so that $M_r(F)=L_N$ in its notation.
For every sufficiently large $n$ and then all sufficiently large
$m$ we get
$$
 \mu(U_{r,(n,m)}\cap L_N)\le 2^{-k}.
$$
When $n\ge N$ we have $L_n\subseteq L_N$, so the same estimate
holds for $V_{r,(n,m)}=U_{r,(n,m)}\cap L_n$.
$\blacksquare$

## Preserving the code

If $D$ is [arithmetically closed](transversal-directed-events.md)
and the graph of $g$ is coded in $D$, the entire family $V$ is
coded in $D$. Each event uses finitely many events of $U$, and
the membership test on words continued by zeros is arithmetic
in the codes of $U,g,t$. If the events of $U$ depend only on
even digits, so do those of $V$, by the same formula.
$\blacksquare$
