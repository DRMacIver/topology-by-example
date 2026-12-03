---
name: Good’s ordinal Dowker space
kind: general
status: lean
lean: TopologyByExample.GoodDowker.ordinal_properties
references:
- {source: good-1996-dowker-manifolds, locator: "Example 2.1 and Fact 2.2, pp. 3–4"}
---
## Statement

Assume [club guessing with cofinal intersections](../axioms/club-guessing-star.md).
There is a [first-countable](../properties/first-countable.md),
[locally compact](../properties/locally-compact.md),
[zero-dimensional](../properties/zero-dimensional.md)
[Hausdorff](../properties/t2.md) space on $\omega_1$ which is
[scattered](../properties/scattered.md) and [normal](../properties/normal.md),
but neither [countably metacompact](../properties/countably-metacompact.md)
nor [completely normal](../properties/completely-normal.md).

## Construction

Partition $\omega_1$ into stationary sets $S_n$ ($n \in \mathbb{N}$), and write
$\ell(\alpha) = n$ when $\alpha \in S_n$. Choose an increasing cofinal ladder
$R_\alpha = (r_\alpha(j))_{j \in \mathbb{N}}$ at every nonzero countable limit
ordinal $\alpha < \omega_1$, as supplied by club guessing with cofinal
intersections.

Define decreasing basic neighbourhoods $B_\alpha(k)$ ($k \in \mathbb{N}$) by
transfinite recursion on $\alpha < \omega_1$, maintaining that
$B_\alpha(k) \subseteq [0, \alpha]$, that all points of
$B_\alpha(k) \setminus \{\alpha\}$ have level strictly less than
$\ell(\alpha)$, and that for every $\gamma < \alpha$ some $B_\alpha(m)$ lies
in $(\gamma, \alpha]$. At a nonlimit ordinal $\alpha$, put
$B_\alpha(k) = \{\alpha\}$. At a nonzero limit ordinal $\alpha$, since
$r_\alpha(j) < r_\alpha(j+1) < \alpha$, for each $j \in \mathbb{N}$ choose the
least $m \in \mathbb{N}$ such that
$$
K_{\alpha, j} = B_{r_\alpha(j+1)}(m) \subseteq (r_\alpha(j), r_\alpha(j+1)].
$$
Then put
$$
B_\alpha(k) = \{\alpha\} \cup
\bigcup_{\substack{j \ge k \\ \ell(r_\alpha(j+1)) + 1 = \ell(\alpha)}} K_{\alpha, j}.
$$
Since $r_\alpha(j) \to \alpha$, for every $\gamma < \alpha$ choosing $k$ with
$r_\alpha(k) \ge \gamma$ puts $B_\alpha(k) \subseteq (\gamma, \alpha]$.
Declare a subset $U \subseteq \omega_1$ open if every $\alpha \in U$ has some
$B_\alpha(k) \subseteq U$.

## Proof

*Local and separation properties.* For every $\beta < \omega_1$, each
$\alpha \le \beta$ has $B_\alpha(0) \subseteq [0, \beta]$ and each
$\alpha > \beta$ has some $B_\alpha(k) \subseteq (\beta, \alpha]$, so every
closed initial segment $[0, \beta]$ is clopen. In particular, ordinal cuts
separate any two distinct points, so the space is Hausdorff. By the
[compact clopen base theorem](good-ordinal-compact-bases.md), the sets
$B_\alpha(k)$ form a countable base of compact clopen neighbourhoods at each
$\alpha$, making the space first-countable, locally compact, and
zero-dimensional. Because every closed initial segment $[0, \beta]$ is open,
the least ordinal in any nonempty subset $A \subseteq \omega_1$ is isolated in
$A$, so the space is scattered.

*Normality.* Suppose a closed set $F \subseteq \omega_1$ meets $S_n$
uncountably. By club guessing with cofinal intersections, there is a club
$C \subseteq \omega_1$ such that for every limit $\alpha \in C$, the ladder
$R_\alpha$ meets $F \cap S_n$ cofinally. Every $\alpha \in C \cap S_{n+1}$ then
has points of $F \cap S_n$ in every $B_\alpha(k)$, so $\alpha \in F$ because
$F$ is closed; thus $F$ contains $C \cap S_{n+1}$, which is uncountable.

Repeating this step shows that every uncountable closed set contains a club
intersection with $S_m$ for all sufficiently large $m$, so any two uncountable
closed sets meet. Consequently, of any two disjoint closed sets $A$ and $B$, at
least one is countable and therefore lies in a proper closed initial segment
$[0, \beta]$. By the
[countable metrizable initial-stage theorem](good-ordinal-initial-stages.md),
$[0, \beta]$ is a countable metrizable clopen subspace, hence normal. Separating
$A \cap [0, \beta]$ and $B \cap [0, \beta]$ inside the clopen subspace
$[0, \beta]$ extends to a separation of $A$ and $B$ in $\omega_1$. Thus the
space is normal.

*Failure of countable metacompactness.* Set $D_n = \bigcup_{j \ge n} S_j$ for
$n \in \mathbb{N}$. Each point $\alpha \notin D_n$ has $\ell(\alpha) < n$, so
$B_\alpha(0) \subseteq \omega_1 \setminus D_n$; thus the sets $D_n$ are closed
and decrease to $\emptyset$. If $U_n \supseteq D_n$ is open, its closed
complement $F = \omega_1 \setminus U_n$ misses $S_n$; if $F$ were uncountable,
it would meet some $S_k$ ($k < n$) uncountably, and repeating the club-guessing
argument $n - k$ times would put points of $S_n$ in $F$, a contradiction.
Hence each $U_n$ has countable complement, so $\bigcap_{n \in \mathbb{N}} U_n$
is nonempty. This contradicts the
[decreasing closed-set property of countably metacompact spaces](countably-metacompact-decreasing-closed-sets.md),
so the space is not countably metacompact.

*Failure of complete normality.* Partition the stationary set $S_1$ into two
disjoint stationary subsets $H$ and $K$. Because each basic neighbourhood
$B_\alpha(0)$ meets level $\ell(\alpha)$ only at $\alpha$, no point of $S_1$
lies in the closure of any subset of $S_1 \setminus \{\alpha\}$, so $H$ and $K$
are separated sets.

Let $U$ be any open neighbourhood of $H$. If $U \cap S_0$ were countable, it
would lie in $[0, \beta]$ for some $\beta < \omega_1$. Applying club guessing
to the uncountable set $S_0$ yields a club $C$ of limit ordinals whose ladders
meet $S_0$ cofinally; since $H$ is stationary, some $\alpha \in H \cap C$
satisfies $\alpha > \beta$. Every basic neighbourhood of $\alpha$ meets $S_0$,
so the open neighbourhood $U \cap (\beta, \omega_1)$ of $\alpha$ meets $S_0$,
contradicting $U \cap S_0 \subseteq [0, \beta]$. Thus $U \cap S_0$ is
uncountable. Applying club guessing to $U \cap S_0$ produces a club $C'$ of
limit ordinals whose ladders meet $U \cap S_0$ cofinally; picking
$\alpha \in K \cap C'$ puts $\alpha \in \overline{U \cap S_0} \subseteq \overline{U}$,
so every open neighbourhood $V$ of $K$ meets $U$. Therefore $H$ and $K$ have no
disjoint open neighbourhoods, and the space is not completely normal.
$\blacksquare$
