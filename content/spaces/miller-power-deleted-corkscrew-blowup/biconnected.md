---
value: true
status: lean
lean: TopologyByExample.MillerPowerDeletedCorkscrewBlowUp.biconnectedSpace
lean_proof: TopologyByExample.MillerPowerDeletedCorkscrewBlowUp.biconnectedSpace required_pos_ch
---
## Proof

The open graph subspace $\Gamma = \{(x, g(x)) : x \in M \setminus \{p\}\}$ is homeomorphic to $M \setminus \{p\}$, which is connected because $M$ is widely connected and $T_1$. The range of $d(\cdot,p)$ on $M\setminus\{p\}$ contains $(0,\delta)$ for some $\delta>0$, by connectedness of $M$. At arbitrarily small radii, $\gamma$ visits each $q_m$ at height $1$. Since the $q_m$ are dense in $D$, every neighbourhood of every fibre point meets $\Gamma$. Thus $X(D)$ is connected as the closure of $\Gamma$.

Suppose for contradiction that $A, B \subseteq X(D)$ are disjoint connected subsets each having at least two points. Write $\pi : X(D) \to M$ for the continuous first projection. Because $D$ is totally disconnected and $\pi$ is injective on $\Gamma$, every fibre of $\pi$ is totally disconnected, so both $\pi(A)$ and $\pi(B)$ are connected subsets of $M$ with at least two points. Since $A \cap B = \emptyset$ and $\pi$ is injective outside the closed fibre over $p$, the intersection $\pi(A) \cap \pi(B)$ is contained in $\{p\}$.

However, in Miller's biconnected set $M$, any two connected subsets $S, T$ with at least two points have infinite intersection. Indeed, if $F = S \cap T$ were finite, write $D_1 = (S \setminus F) \cap \Delta_0$, where $\Delta_0$ is the countable dense seed of $M$. Either $D_1$ or $\Delta_0 \setminus D_1$ is locally dense in a strip rectangle of the ambient bucket-handle continuum; in the latter case, removing the finite set $F$ preserves local density because the continuum has no isolated points, so $(\Delta_0 \setminus D_1) \setminus F$ is also a good trace. The corresponding separating curve trace of $M$ then lies entirely in $S \setminus T$ or entirely in $M \setminus S$. In the first case $T$ misses the separating curve, and in the second case $S$ misses it. Both $S$ and $T$ are dense by wide connectedness, so they meet both open sides of the curve. A connected set meeting both sides must meet the curve. This contradiction shows that $X(D)$ is biconnected. $\blacksquare$
