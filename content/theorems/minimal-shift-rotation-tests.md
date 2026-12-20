---
name: 'A fixed-point-free minimal shift with simultaneous rotation limits'
kind: general
status: lean
lean: TopologyByExample.GlasnerStudy.exists_minimal
concerns:
  properties: [compact, metrizable]
  spaces: [circle, three-sphere]
references:
  - {source: monothetic-glasner-2026, locator: 'The periodic approximation and compact shift', note: 'The sphere step and the two estimates'}
  - {source: farhangi-katznelson-2026, locator: 'Lemmas 6.1 and A.1', note: 'The torus and sphere inputs'}
---
## Statement

There is a homeomorphism $T$ of a nonempty
[compact](../properties/compact.md) [metrizable](../properties/metrizable.md)
space with all two-sided orbits dense and no fixed point such that,
for each sequence $(\alpha_j)$ in the [circle](../spaces/circle/index.md)
$\mathbb T=\mathbb R/\mathbb Z$, there are integers $u_k$ with
$$
  T^{u_k}\to T,\qquad T^{-u_k}\to T^{-1},\qquad
  u_k\alpha_j\to0\quad\text{for all }j.
$$
The two map limits are compact-open.

## Proof

Use the [three-sphere](../spaces/three-sphere/index.md) $S^3$
of unit quaternions in $\mathbb C^2$, and put $\xi_m=\exp(2\pi i/m)$.
The periodic approximation lemma for this sphere gives the
following step for $m\geq2$, $L,d\geq1$, $\delta,\eta>0$. There are
$N\geq2$, a finite set $S$ of integers of absolute value at most
$N$, and a continuous $P:S^3\to S^3$ with
$$
\begin{aligned}
 |P(\xi_N^t y)-\xi_m^t P(y)|&\leq\delta && (t\in\mathbb Z,\ |t|\leq L),\\
 |P(\xi_N^s y)-\xi_m P(y)|&\leq\delta && (s\in S)
\end{aligned}
$$
for every $y$. For each $\alpha\in\mathbb T^d$ some $s\in S$ gives
$\|s\alpha\|<\eta$ in maximum norm.

*Keeping two estimates.* Start with $m_0=4$, $L_0=1$ and $F_0$
the identity on the sphere. Put $a=|\xi_4-1|$ and
$r_k=(a/2)2^{-k}$. Apply the step with $m_k,L_k,d=k+1,\eta=r_k$,
choosing $\delta$ small enough that points at distance at most
$\delta$ have $F_k$-images within $r_k-r_{k+1}$. With the resulting
$N,S_k,P_k$ put $m_{k+1}=N$, $L_{k+1}=\max(L_k,N)$ and
$F_{k+1}=F_k\circ P_k$.

In the word $w_n(q)=F_n(\xi_{m_n}^q)$, adjacent entries have distance
at least $a/2+r_n$. Indeed this starts at $a$ and the first estimate
costs at most $r_k-r_{k+1}$ at each step. This argument applies to
$F_n(\xi_{m_n}^q y)$ for every starting point $y$, since the initial
distance is unchanged by right multiplication. For $s\in S_k$
and $n>k$ the entries at $q+s$ and $q+1$ are at distance at most
$2(r_k-r_n)$. At the first step they are within $r_k-r_{k+1}$
of the same image. Each subsequent step costs twice the corresponding
error, since both powers are now within the old bound.

*The limit space.* Intersect the closures of all tails of the words
and their translates in $(S^3)^{\mathbb Z}$. This gives a nonempty
compact invariant metrizable space by nested compactness. Adjacent
entries remain separated by $a/2$, so the shift $T$ has no fixed
point. Choose $u_k\in S_k$ testing the first $k+1$ angles. Then
$u_k\alpha_j\to0$ for all $j$, and in each coordinate $T^{u_k}$
is within $2r_k$ of $T$ uniformly on the space. The same holds for
the inverses by shifting the coordinate by $-u_k-1$. This implies
compact-open convergence in both directions. Indeed a failure on
a compact set gives a sequence of points there with a convergent
subsequence, whose images then converge coordinatewise to the
required image of its limit.

Pass to a [minimal subsystem](minimal-integer-subsystem.md).
Both limits [restrict](restriction-compact-powers.md). $\blacksquare$
