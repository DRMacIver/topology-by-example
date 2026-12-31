---
name: 'Under CH some gap has both sides cofinal in the opposite polars'
order: 3
status: lean
axioms: [ch]
lean: TopologyByExample.Alpha.PolarGap.Recursion.exists_cofinal
---
## Statement

Under the [continuum hypothesis](../../../axioms/ch.md) there is a
[two-sided gap](../index.md) such that every member of $\mathcal A^\perp$
is almost contained in a $B_\alpha$ and every member of
$\mathcal B^\perp$ is almost contained in an $A_\alpha$.

## Proof

Enumerate all subsets of $\mathbb N$ as $(D_\alpha)_{\alpha<\omega_1}$.
Construct the pairs $(A_\alpha,B_\alpha)$ by recursion, keeping them
disjoint at each index, strictly increasing modulo finite sets on each
side and with $\mathbb N\setminus(A_\alpha\cup B_\alpha)$ infinite.

*Choosing points at stage $\alpha$.* Put $U_\beta=A_\beta\cup B_\beta$
for $\beta<\alpha$. If $D_\alpha$ is infinite and each
$D_\alpha\setminus U_\beta$ is infinite, put $D=D_\alpha$.
Otherwise put $D=\mathbb N$. Choose distinct points of $D$ successively,
at step $n$ avoiding the sets $U_\beta$ among the first $n$ earlier
pairs in a countable listing. For finitely many pairs use the whole
list once $n$ reaches its length. This choice is possible since any
nonempty finite union of earlier $U_\beta$ is almost contained in
the one with largest ordinal index. The chosen set $P$ is infinite
and meets each $U_\beta$ only finitely.

*Extending the pair.* In the same listing write the earlier pairs
as $(A'_i,B'_i)$. Put
$$
L=\bigcup_i\left(A'_i\setminus\bigcup_{j\le i} B'_j\right).
$$
Each $A'_i$ meets each $B'_j$ only finitely, by almost containment in
the disjoint layers at the larger ordinal index. Thus
$A'_i\subseteq^* L$. Only terms with $i<j$ can contribute to
$L\cap B'_j$, so this intersection is finite as well.
Split $P$ into three infinite pieces $P_0,P_1,P_2$ and take
$$
A_\alpha=(L\setminus P)\cup P_0,\qquad
B_\alpha=((\mathbb N\setminus L)\setminus P)\cup P_1.
$$
The two new layers are disjoint and omit $P_2$. Each almost contains
every earlier layer on its side since $P$ meets those layers only
finitely. The pieces $P_0,P_1$ ensure strict increase.

*Cofinality.* Suppose $D_\alpha$ meets every $A_\beta$ only finitely
and is almost contained in no $B_\beta$. Then it is infinite and
$D_\alpha\setminus U_\beta$ is infinite for every $\beta<\alpha$.
Thus stage $\alpha$ chose $P\subseteq D_\alpha$, so the infinite set
$P_0$ lies in $D_\alpha\cap A_\alpha$, a contradiction. If $D_\alpha$
meets every $B_\beta$ only finitely and is almost contained in no
$A_\beta$, the same test puts $P_1$ in $D_\alpha\cap B_\alpha$.

*The gap condition.* A separator would be in $\mathcal B^\perp$,
hence almost contained in some $A_\beta$. It could not almost
contain $A_{\beta+1}$. $\blacksquare$
