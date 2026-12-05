---
value: true
status: lean
lean: TopologyByExample.MillerNyikosDeletedCorkscrewBlowUp.biconnectedSpace
lean_proof: TopologyByExample.MillerNyikosDeletedCorkscrewBlowUp.biconnectedSpace required_pos_diamond
---
## Proof

The open graph subspace $\Gamma = \{(x, g(x)) : x \in M \setminus \{p\}\}$ is homeomorphic to $M \setminus \{p\}$, which is connected because $M$ is widely connected and $T_1$. Because $d(\cdot, p)$ maps $M \setminus \{p\}$ onto an interval $(0, \delta)$ and $\gamma$ visits every point of the dense sequence $(q_m)$ at height $1$ at arbitrarily small positive radii, $\Gamma$ is dense in $X(D)$; hence $X(D)$ is connected.

Suppose for contradiction that $A, B \subseteq X(D)$ are disjoint connected subsets each having at least two points. Write $\pi : X(D) \to M$ for the continuous first projection. Because $D$ is totally disconnected and $\pi$ is injective on $\Gamma$, every fibre of $\pi$ is totally disconnected, so both $\pi(A)$ and $\pi(B)$ are connected subsets of $M$ with at least two points. Since $A \cap B = \emptyset$ and $\pi$ is injective outside the closed fibre over $p$, the intersection $\pi(A) \cap \pi(B)$ is contained in $\{p\}$.

However, in Miller's biconnected set $M$, any two connected subsets $S, T$ with at least two points have infinite intersection. Indeed, if $F = S \cap T$ were finite, write $D_1 = (S \setminus F) \cap \Delta_0$, where $\Delta_0$ is the countable dense seed of $M$. Either $D_1$ or $\Delta_0 \setminus D_1$ is locally dense in a strip rectangle of the ambient bucket-handle continuum; in the latter case, removing the finite set $F$ preserves local density because the continuum has no isolated points, so $(\Delta_0 \setminus D_1) \setminus F$ is also a good trace. The corresponding separating curve trace of $M$ then lies entirely in $S \setminus T$ or entirely in $M \setminus S$, contradicting that every connected subset of $M$ with at least two points is dense in $M$ and therefore meets every separating set. This contradiction shows that $X(D)$ is biconnected. $\blacksquare$
