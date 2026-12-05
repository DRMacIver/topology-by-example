---
value: true
status: lean
lean: TopologyByExample.BingHArcSpace.perfectlyNormalSpace
---
## Proof

We show that $A(X)$ is normal and that every closed subset of $A(X)$ is a $G_\delta$ set, and
conclude by the characterisation that
[a space is perfectly normal if and only if it is normal and every closed set is $G_\delta$](../../theorems/perfectly-normal-iff-normal-closed-g-delta.md).

*Normality.* Let $A, B \subseteq A(X)$ be disjoint closed sets. Because $v : X \to A(X)$ is
continuous and [Bing’s Example H is perfectly normal](../bing-example-h/perfectly-normal.md) and
hence normal, choose disjoint open sets $U_A, U_B \subseteq X$ with $v^{-1}(A) \subseteq U_A$ and
$v^{-1}(B) \subseteq U_B$. Using normality of $X$ again, refine $U_A$ and $U_B$ to open
neighbourhoods with disjoint closures, and for every vertex $x \in U_A$ choose an open
neighbourhood $N_A(x) \subseteq U_A$ whose internal edges miss $B$ (from condition (4) applied to
$A(X) \setminus B$), and similarly $N_B(x) \subseteq U_B$ missing $A$. Choosing sufficiently small
collar widths $\varepsilon_A, \varepsilon_B \le \tfrac13$ around vertices in $U_A$ and $U_B$ so
that the collars of $U_A$ miss $B$ and those of $U_B$ miss $A$, the resulting open collar
neighbourhoods separate $A \cap v(X)$ and $B \cap v(X)$ with disjoint closures on each edge. On
every open edge $(u, w) \in E(X)$, the remaining compactly separated closed traces of $A$ and $B$
inside the Euclidean interval $(0, 1)$ are separated by disjoint open sets of $(0, 1)$ missing the
opposite collar, whose union with the collars yields disjoint open sets in $A(X)$ containing $A$
and $B$.

*Every closed set is $G_\delta$.* For each $n \in \mathbb{N}$ and $x \in X$, define the open
neighbourhood $N_n(x) \subseteq X$ to be the basic spike $N(p, \emptyset, n)$ if $x = x_p$ is a
distinguished point of $X$, and $\{x\}$ otherwise. Each family $n \mapsto N_n(x)$ is decreasing.
Moreover, for any distinct $u, w \in X$ there exists $n \in \mathbb{N}$ such that no $x \in X$
satisfies $u, w \in N_n(x)$: if both $u$ and $w$ are distinguished then $n = 0$ works because no
spike contains two distinct distinguished points; if $u$ is not distinguished then $n = u(\emptyset)$
works because every non-distinguished point in a spike of height $n$ has value greater than $n + 1$
at $\emptyset$; and symmetrically if $w$ is not distinguished.

Now let $F \subseteq A(X)$ be closed. Since $v^{-1}(F)$ is closed in the perfectly normal space $X$,
write $v^{-1}(F) = \bigcap_{n \in \mathbb{N}} U_n$ with each $U_n \subseteq X$ open. For each edge
$e = (u, w) \in E(X)$, the trace $F_e = \{t \in (0, 1) : e(u, w; t) \in F\}$ is closed in the
metric space $(0, 1)$, so the open $\frac{1}{n + 1}$-thickenings
$O_{e, n} = \{t \in (0, 1) : \operatorname{dist}(t, F_e) < \tfrac{1}{n + 1}\}$ form a decreasing
sequence of open subsets of $(0, 1)$ with $\bigcap_{n \in \mathbb{N}} O_{e, n} = F_e$. For each
$n \in \mathbb{N}$, define
$$
W_n = H\bigl(U_n,\, x \mapsto U_n \cap N_n(x),\, \tfrac{1}{n + 1}\bigr) \cup
  \bigcup_{e \in E(X)} \{e(u, w; t) : t \in O_{e, n}\}.
$$
Each $W_n$ is open in $A(X)$ and contains $F$. Conversely, suppose $z \in \bigcap_{n \in \mathbb{N}} W_n$.
If $z = v(x)$, then $x \in U_n$ for all $n$, so $x \in v^{-1}(F)$ and $z \in F$. If
$z = e(u, w; t)$ with $u \ne w$ and $t \in (0, 1)$, pick $n_1$ with $\frac{1}{n_1 + 1} < \min(t, 1 - t)$
and $n_2$ such that no $x \in X$ has both $u, w \in N_{n_2}(x)$. For every $k \in \mathbb{N}$ and
$m = \max(k, n_1, n_2)$, the point $e(u, w; t)$ cannot lie in the collar part of $W_m$, so it must
lie in $\{e(u, w; s) : s \in O_{e, m}\}$, giving $t \in O_{e, m} \subseteq O_{e, k}$. Hence
$t \in \bigcap_{k \in \mathbb{N}} O_{e, k} = F_e$, so $z \in F$. Thus
$F = \bigcap_{n \in \mathbb{N}} W_n$ is a $G_\delta$ set. $\blacksquare$
