---
value: true
status: lean
lean: TopologyByExample.SatW1Warsaw.warsawCircle_acyclicSpace
---
The Warsaw circle $W$ is nonempty and [injectively path connected](injectively-path-connected.md), hence path connected. We
show that $H_n(W; \mathbb{Z}) = 0$ for every $n \ge 1$.

*Every singular simplex misses a tail of $G$.* Let $\sigma : \Delta^n \to W$ be continuous. Suppose
that for every $k \ge 0$ there is $t_k \in \Delta^n$ with $0 < x(\sigma(t_k)) < 1/(k + 3)$ and
$y(\sigma(t_k)) > -3/2$. By compactness of $\Delta^n$, a subsequence $t_{k_j}$ converges to some
$t_0 \in \Delta^n$, for which $x(\sigma(t_0)) = 0$ and $y(\sigma(t_0)) \ge -1 > -3/2$. Since
$U = \{p \in \mathbb{R}^2 : p_1 < 1/2,\; p_2 > -3/2\}$ is open, continuity of $\sigma$ at $t_0$
gives a convex neighbourhood of $t_0$ in $\Delta^n$ mapped into $W \cap U$. For large $j$ this
neighbourhood contains $t_{k_j}$, so the line segment from $t_0$ to $t_{k_j}$ maps to a path in
$W \cap U$ joining a point on the vertical axis to a point on $G$. No such path exists, because a
point of $W \cap U$ with positive abscissa lies on $G$ and $y = \sin(1/x)$ oscillates between $-1$
and $1$ arbitrarily close to $x = 0$. Hence there exists $\delta \in (0, 1/2)$ such that $\sigma$
takes values in
$$W_\delta = W \setminus \{p \in W : 0 < p_1 < \delta,\; p_2 > -3/2\}.$$

*Each $W_\delta$ is contractible.* For $\delta \in (0, 1]$, the subset $W_\delta$ is closed in the
compact space $W$ and admits a continuous bijection onto the closed interval
$[-3, 5 + \sin 1 - \delta]$, given on $A$ by $(x, y) \mapsto 2x + (2x - 1)(y + 2)$ and on
$G \cap \{x \ge \delta\}$ by $(x, y) \mapsto 5 + \sin 1 - x$. Therefore $W_\delta$ is homeomorphic
to a closed interval and is contractible, so $H_n(W_\delta; \mathbb{Z}) = 0$ for all $n \ge 1$.

*Every positive-degree cycle bounds.* Let $c$ be a singular $n$-cycle in $W$ with $n \ge 1$. If $c$
has empty support then $c = 0$. Otherwise its support is finite, so taking $\delta$ to be the
minimum of the tail bounds for the simplices in the support of $c$ yields $\delta \in (0, 1/2)$
such that $c = \iota_*(c')$ for a singular $n$-chain $c'$ in $W_\delta$, where
$\iota : W_\delta \hookrightarrow W$ is the inclusion. Since $\iota$ is injective, $\iota_*$ is
injective on singular chains, so $\iota_*(\partial c') = \partial c = 0$ implies $\partial c' = 0$.
Because $H_n(W_\delta; \mathbb{Z}) = 0$, there is an $(n + 1)$-chain $b'$ in $W_\delta$ with
$\partial b' = c'$. Then $\partial(\iota_*(b')) = \iota_*(\partial b') = c$, so $[c] = 0$ in
$H_n(W; \mathbb{Z})$. $\blacksquare$

Being acyclic, $W$ is also [rationally acyclic](../../theorems/acyclic-implies-rationally-acyclic.md)
and has [finitely generated total homology](../../theorems/acyclic-implies-finitely-generated-homology.md),
[torsion-free homology](../../theorems/acyclic-implies-torsion-free-homology.md), and
[trivial first homology](../../theorems/acyclic-implies-trivial-first-homology.md); together with
[simple connectedness](simply-connected.md), acyclicity implies that $W$ is
[aspherical](../../theorems/acyclic-simply-connected-implies-aspherical.md).
