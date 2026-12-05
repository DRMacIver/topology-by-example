---
value: true
status: lean
lean: TopologyByExample.BingHBernsteinSpace.perfectlyNormalSpace
---
## Proof

We show that $B(X)$ is normal and that every closed subset of $B(X)$ is a $G_\delta$ set, and
conclude by the characterisation that
[a space is perfectly normal if and only if it is normal and every closed set is $G_\delta$](../../theorems/perfectly-normal-iff-normal-closed-g-delta.md).

*Normality.* Let $A, B \subseteq B(X)$ be disjoint closed sets. Since
[Bing’s Example H is perfectly normal](../bing-example-h/perfectly-normal.md) and hence normal,
disjoint open sets $U_A, U_B \subseteq X$ with disjoint closures separate $v^{-1}(A)$ and
$v^{-1}(B)$. Choosing for each $x \in U_A$ an open neighbourhood $N_A(x) \subseteq U_A$ whose
internal edges miss $B$ (by condition (4) applied to $B(X) \setminus B$), and similarly
$N_B(x) \subseteq U_B$ missing $A$, together with collar radii smaller than $d_0 / 3$ so that
collars around $U_A$ miss $B$ and collars around $U_B$ miss $A$, produces disjoint open collar
neighbourhoods separating $A \cap v(X)$ and $B \cap v(X)$. On each metric open edge $A^\circ$, the
remaining closed traces of $A$ and $B$ are separated by disjoint open subsets of $A^\circ$ avoiding
the opposite collar, and taking unions gives disjoint open sets in $B(X)$ containing $A$ and $B$.

*Every closed set is $G_\delta$.* For each $n \in \mathbb{N}$ and $x \in X$, define the open
neighbourhood $N_n(x) \subseteq X$ to be the basic spike $N(p, \emptyset, n)$ if $x = x_p$ is a
distinguished point of $X$, and $\{x\}$ otherwise. Each family $n \mapsto N_n(x)$ is decreasing,
and for any distinct $u, w \in X$ there exists $n \in \mathbb{N}$ such that no $x \in X$ satisfies
$u, w \in N_n(x)$: if both are distinguished then $n = 0$ works because each spike contains only
its centre among distinguished points, while if $u$ is not distinguished then $n = u(\emptyset)$
works because every non-distinguished point in a spike of height $n$ takes value greater than
$n + 1$ at $\emptyset$ (and symmetrically if $w$ is not distinguished).

Let $F \subseteq B(X)$ be closed. Since $v^{-1}(F)$ is closed in the perfectly normal space $X$,
write $v^{-1}(F) = \bigcap_{n \in \mathbb{N}} U_n$ with each $U_n \subseteq X$ open. For each edge
$e = (u, w) \in E(X)$, the closed trace $F_e = \{s \in A^\circ : e(u, w; s) \in F\}$ in the metric
space $A^\circ$ is the intersection of the decreasing open thickenings
$O_{e, n} = \{s \in A^\circ : \operatorname{dist}(s, F_e) < \tfrac{1}{n + 1}\}$. Define
$$
W_n = H\bigl(U_n,\, x \mapsto U_n \cap N_n(x),\, \tfrac{1}{n + 1}\bigr) \cup
  \bigcup_{e \in E(X)} \{e(u, w; s) : s \in O_{e, n}\}.
$$
Each $W_n$ is open in $B(X)$ and contains $F$. Conversely, if $z \in \bigcap_{n \in \mathbb{N}} W_n$,
then for $z = v(x)$ we get $x \in \bigcap_{n \in \mathbb{N}} U_n = v^{-1}(F)$, while for
$z = e(u, w; s)$ choosing $n_1$ with $\frac{1}{n_1 + 1} < \min(d(s, p_0), d(s, p_1))$ and $n_2$
separating $u$ and $w$ in $N_{n_2}$ forces $s \in O_{e, m} \subseteq O_{e, k}$ for every
$k \in \mathbb{N}$ and $m = \max(k, n_1, n_2)$, so $s \in F_e$ and $z \in F$. Thus
$F = \bigcap_{n \in \mathbb{N}} W_n$ is a $G_\delta$ set. $\blacksquare$
