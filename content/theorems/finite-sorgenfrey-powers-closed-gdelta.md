---
name: Closed G-delta sets in finite Sorgenfrey powers
kind: general
status: lean
lean: TopologyByExample.SorgenfreyPower.isGδ_closed_fin
concerns:
  spaces: [sorgenfrey-line, sorgenfrey-plane]
references:
  - {source: heath-michael-1971, locator: "Lemma 2.3, pp. 186–187"}
---
## Statement

For every nonnegative integer $n$, every closed subset of the finite power
$\mathbb{S}^n$ of the [Sorgenfrey line](../spaces/sorgenfrey-line/index.md) is
$G_\delta$.

## Proof

We induct on $n$. For $n = 0$, the empty product $\mathbb{S}^0$ has a single
point, so every subset is open and hence $G_\delta$. Suppose now that the
result holds in dimension $n$.

For each coordinate $i \in \{1, \dots, n+1\}$, let $\tau_i$ be the *mixed
topology* on $\mathbb{S}^{n+1}$ obtained by giving coordinate $i$ the ordinary
Euclidean topology on $\mathbb{R}$ and all other coordinates the Sorgenfrey
topology. Then $(\mathbb{S}^{n+1}, \tau_i)$ is homeomorphic to
$\mathbb{S}^n \times \mathbb{R}$, so by the induction hypothesis and the
[second countable factor theorem](closed-gdelta-product-second-countable.md),
every $\tau_i$-closed subset is $G_\delta$ in $\tau_i$, and equivalently every
$\tau_i$-open subset is $F_\sigma$ in $\tau_i$.

Fix a Sorgenfrey-open subset $U \subseteq \mathbb{S}^{n+1}$, and let $U_i$ be
the interior of $U$ in the topology $\tau_i$. Each $U_i$ is $F_\sigma$ in
$\tau_i$, hence also $F_\sigma$ in the finer Sorgenfrey product topology on
$\mathbb{S}^{n+1}$. For $x \in \mathbb{S}^{n+1}$ and $r > 0$, set
$$
W_r(x) = \prod_{j=1}^{n+1} [x_j, x_j + r), \qquad
A_r = \Bigl\{x \in U \setminus \bigcup_{i=1}^{n+1} U_i : W_r(x) \subseteq U\Bigr\}.
$$
Because the boxes $W_{1/m}(x)$ ($m \ge 1$) form a neighbourhood base at $x$ in
$\mathbb{S}^{n+1}$, we have
$$
U = \bigcup_{i=1}^{n+1} U_i \cup \bigcup_{m \ge 1} A_{1/m}.
$$

We show that $A_r$ is closed in $\mathbb{S}^{n+1}$ for each $r > 0$. Fix
$x \notin A_r$. Partition $A_r$ into the finitely many parts
$A_{r, L} = \{y \in A_r : \{j : y_j = x_j\} = L\}$ indexed by subsets
$L \subseteq \{1, \dots, n+1\}$. If $A_{r, L}$ misses $W_r(x)$, then $W_r(x)$
is a Sorgenfrey-open neighbourhood of $x$ disjoint from $A_{r, L}$. Otherwise
choose $z \in A_{r, L} \cap W_r(x)$. For each $i \notin L$, we have
$x_i \le z_i < x_i + r$ and $z_i \ne x_i$, so $x_i < z_i$. Hence
$$
N_L = W_r(x) \cap \{y \in \mathbb{S}^{n+1} : y_i < z_i \text{ for all } i \notin L\}
$$
is a Sorgenfrey-open neighbourhood of $x$.

Suppose for contradiction that some $y \in A_{r, L} \cap N_L$. For $j \in L$,
$y_j = x_j = z_j \in [y_j, y_j + r)$; for $i \notin L$, $y \in W_r(x)$ and
$y_i \ne x_i$ give $x_i < y_i$, while $y \in N_L$ and $z \in W_r(x)$ give
$y_i < z_i < x_i + r < y_i + r$. Because $y \in A_r$ and $x \notin A_r$, we
have $y \ne x$, so there exists at least one coordinate $i \notin L$. The box
obtained from $W_r(y)$ by replacing $[y_i, y_i + r)$ with the open interval
$(y_i, y_i + r)$ is open in $\tau_i$, contains $z$, and lies in
$W_r(y) \subseteq U$. This puts $z \in U_i$, contradicting
$z \in A_r \subseteq U \setminus \bigcup_k U_k$. Thus $N_L \cap A_{r, L} = \emptyset$.

Intersecting these finitely many open neighbourhoods of $x$ excludes all of
$A_r$, proving that $A_r$ is closed in $\mathbb{S}^{n+1}$. Therefore $U$ is
$F_\sigma$, and taking complements shows that every closed subset of
$\mathbb{S}^{n+1}$ is $G_\delta$, completing the induction. $\blacksquare$
