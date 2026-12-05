---
value: true
status: lean
lean: TopologyByExample.S2MillerRefinements.MillerTodorcevicStrongS.perfectlyNormalSpace
lean_proof: TopologyByExample.S2MillerRefinements.MillerTodorcevicStrongS.perfectlyNormalSpace required_pos_ch
---
## Proof

We show that $X$ is normal and that every closed subset of $X$ is a $G_\delta$ set, and conclude by
the characterisation that
[a space is perfectly normal if and only if it is normal and every closed set is $G_\delta$](../../theorems/perfectly-normal-iff-normal-closed-g-delta.md).

*Normality.* Let $A, B \subseteq X$ be disjoint closed sets. Because
[Todorčević’s strong S-space is perfectly normal](../todorcevic-strong-s-space/perfectly-normal.md)
and hence normal, choose disjoint open sets $U_0, V_0 \subseteq D$ separating $A \cap D$ and
$B \cap D$. Covering each point of $A \cap D$ by a collar inside $C(U_0, 1, 1)$ whose closure in
$X$ misses $B$ yields an open set $W_A \supseteq A \cap D$ whose closure misses $B$, and similarly
an open set $W_B \supseteq B \cap D$ whose closure misses $A$. Because $M^{\circ}$ is second
countable and metrizable, $A \cap M^{\circ}$ is covered by countably many open balls in $M^{\circ}$
whose closures in $X$ miss $B$, and $B \cap M^{\circ}$ is covered by countably many open balls in
$M^{\circ}$ whose closures in $X$ miss $A$. Combining the two countable open covers by the standard
inductive difference construction produces disjoint open sets in $X$ separating $A$ and $B$.

*Every closed set is $G_\delta$.* Let $F \subseteq X$ be closed. Since $F \cap D$ is closed in the
perfectly normal space $D$, write $F \cap D = \bigcap_{n \in \mathbb{N}} U_n$ with each
$U_n \subseteq D$ open. Since $F \cap M^{\circ}$ is closed in the metric space $M^{\circ}$, its
open thickenings $O_n = \{z \in M^{\circ} : \operatorname{dist}(z, F \cap M^{\circ}) < \tfrac{1}{n + 1}\}$
form a decreasing sequence of open sets in $M^{\circ}$ with $\bigcap_{n \in \mathbb{N}} O_n = F \cap M^{\circ}$.
For each $n \in \mathbb{N}$, define
$$
W_n = C\bigl(U_n, \tfrac{1}{n + 1}, 1\bigr) \cup O_n.
$$
Each $W_n$ is open in $X$ and contains $F$. Conversely, let $w \in \bigcap_{n \in \mathbb{N}} W_n$.
If $w \in D$, then $w \in U_n$ for every $n$, so $w \in F \cap D$. If $w \in M^{\circ}$, pick
$n_0 \in \mathbb{N}$ with $\frac{1}{n_0 + 1} < d(w, p_0)$; for every $k \in \mathbb{N}$ and
$m = \max(k, n_0)$, we have $w \notin C(U_m, \tfrac{1}{m + 1}, 1)$, so $w \in O_m \subseteq O_k$.
Hence $w \in \bigcap_{k \in \mathbb{N}} O_k = F \cap M^{\circ}$. Thus
$F = \bigcap_{n \in \mathbb{N}} W_n$ is a $G_\delta$ set. $\blacksquare$
