---
value: true
status: lean
lean: TopologyByExample.KnasterBingHBouquet.perfectlyNormalSpace
---
## Proof

We show that $B(D)$ is normal and that every closed subset of $B(D)$ is a $G_\delta$ set, and
conclude by the characterisation that
[a space is perfectly normal if and only if it is normal and every closed set is $G_\delta$](../../theorems/perfectly-normal-iff-normal-closed-g-delta.md).

*Normality.* Let $F, G \subseteq B(D)$ be disjoint closed sets. Since
[Bing’s Example H is perfectly normal](../bing-example-h/perfectly-normal.md) and hence normal,
disjoint open sets $V_F, V_G \subseteq D$ with disjoint closures separate $\beta^{-1}(F)$ and
$\beta^{-1}(G)$. Choosing a small apex ball around $a$ avoiding whichever of $F$ or $G$ omits $a$
and small collars around $V_F$ and $V_G$ avoiding the opposite closed set separates the traces of
$F$ and $G$ at $a$ and on $\beta(D)$ with disjoint closures on each petal; separating the remaining
closed traces inside each metric open petal $K^{\circ}$ and taking unions yields disjoint open sets
in $B(D)$ containing $F$ and $G$.

*Every closed set is $G_\delta$.* Let $F \subseteq B(D)$ be closed. Because $\beta^{-1}(F)$ is
closed in the perfectly normal space $D$, write $\beta^{-1}(F) = \bigcap_{n \in \mathbb{N}} U_n$
with each $U_n \subseteq D$ open. For each $x \in D$, the closed trace
$F_x = \{z \in K^{\circ} : \pi(x, z) \in F\}$ in the metric space $K^{\circ}$ is the intersection
of the decreasing open thickenings
$O_{x, n} = \{z \in K^{\circ} : \operatorname{dist}(z, F_x) < \tfrac{1}{n + 1}\}$. For each
$n \in \mathbb{N}$, define
$$
W_n = \bigl(A(\tfrac{1}{n + 1}) \text{ if } a \in F \text{ else } \emptyset\bigr) \cup
  N(U_n, \tfrac{1}{n + 1}) \cup
  \bigcup_{x \in D} \{\pi(x, z) : z \in O_{x, n}\}.
$$
Each $W_n$ is open in $B(D)$ and contains $F$. Conversely, let $u \in \bigcap_{n \in \mathbb{N}} W_n$.
If $u = a$, then $a \in W_0$ forces $a \in F$. If $u = \beta(x)$, then $x \in U_n$ for every $n$,
so $x \in \beta^{-1}(F)$ and $u \in F$. If $u = \pi(x, z)$, choose $n_0 \in \mathbb{N}$ with
$\frac{1}{n_0 + 1} < \min(d(z, p), d(z, b_0))$; then for every $k \in \mathbb{N}$ and
$m = \max(k, n_0)$, the point $\pi(x, z)$ misses both $A(\tfrac{1}{m + 1})$ and
$N(U_m, \tfrac{1}{m + 1})$, so $z \in O_{x, m} \subseteq O_{x, k}$. Thus
$z \in \bigcap_{k \in \mathbb{N}} O_{x, k} = F_x$, so $u \in F$. Hence
$F = \bigcap_{n \in \mathbb{N}} W_n$ is a $G_\delta$ set. $\blacksquare$
