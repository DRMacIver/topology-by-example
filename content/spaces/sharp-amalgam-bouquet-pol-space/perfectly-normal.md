---
value: true
status: lean
lean: TopologyByExample.LiphamPol.AmalgamPol.perfectlyNormalSpace
---
## Proof

*Normality.* Pol's space $B$ is [perfectly normal](../pol-space/perfectly-normal-t1.md), hence normal. So
for disjoint closed $H, G \subseteq X$ there is an open $V \supseteq H \cap B$ in $B$ whose closure misses
$G \cap B$. This is the only property of $B$ used in the construction of an open $O \supseteq H$ with
$\overline{O} \cap G = \emptyset$ given for
[the bouquet over $\omega_1$](../sharp-amalgam-bouquet-omega-one/completely-normal.md), so $X$ is normal.

*Closed sets are $G_\delta$.* Let $F \subseteq X$ be closed. Choose open $V_n$ in $B$ with
$\bigcap_n V_n = F \cap B$, a decreasing base $(U_n)$ at $y_0$ with $U_n \cap P = \{y_0\}$, and, for each
$k \in K$, a decreasing base $(U_n(k))$ at $k$, the sets $U_1(k)$ being pairwise disjoint and containing
no other port. Fix a metric on $Y$, and let $G_n$ be the union of the collar $C(U_n, V_n)$, the sets
$\pi^{-1}(U_n(k))$ for $k \in F \cap K$, and the points $\iota_b(y)$ with $y \notin P$ and $y$ within
$1/n$ of $\iota_b^{-1}(F)$. Each $G_n$ is open and contains $F$.

A point of $B$ lying in every $G_n$ lies in every $V_n$, hence in $F$; a shared port lies in $G_n$ only if
it is in $F$. A point $\iota_b(y)$ with $y \notin P$ lies, for all large $n$, neither in $C(U_n, V_n)$ nor
in any $\pi^{-1}(U_n(k))$. So if it lies in every $G_n$, then $y$ is in the closure of the closed set
$\iota_b^{-1}(F)$. Hence $F = \bigcap_n G_n$. $\blacksquare$
