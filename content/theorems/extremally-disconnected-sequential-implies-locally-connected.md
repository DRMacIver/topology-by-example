---
name: Extremally disconnected sequential spaces are locally connected
kind: implication
hypotheses: [extremally-disconnected, sequential]
conclusion: locally-connected
status: lean
lean: TopologyByExample.locallyConnectedSpace_of_extremallyDisconnected_sequential
---
## Statement

Every [extremally disconnected](../properties/extremally-disconnected.md)
[sequential](../properties/sequential.md) space is
[locally connected](../properties/locally-connected.md).

## Proof

Let $x \in X$ and let $U_0$ be an open neighbourhood of $x$. Let $\mathcal{C}$
be the family of subsets $W \subseteq U_0$ containing $x$ that are open in $X$
and closed in $U_0$, and set $Q = \bigcap \mathcal{C}$.

*Claim 1: $Q$ is open.* Suppose not; then $X \setminus Q$ is not closed, so by
sequentiality some sequence $(u_n)$ in $X \setminus Q$ converges to a point
$z \in Q$. Starting from $W_0 = U_0$, recursively pick strictly increasing
indices $n_k$ and sets $W_{k+1} \in \mathcal{C}$ with $W_{k+1} \subseteq W_k$,
$u_{n_k} \in W_k$, and $u_{n_k} \notin W_{k+1}$ (using $z \in W_k$ and
$u_{n_k} \notin Q$). The sets $V_k = W_k \setminus W_{k+1}$ are pairwise
disjoint and open in $X$, with $u_{n_k} \in V_k$. Setting
$E = \bigcup_{j=0}^\infty V_{2j}$ and $O = \bigcup_{j=0}^\infty V_{2j+1}$
yields disjoint open sets whose closures both contain $z$. By extremal
disconnectedness $\overline{E}$ is open, so $\overline{E}$ meets $O$, whence
$E$ meets $O$, a contradiction.

*Claim 2: $Q$ is connected.* Suppose $Q$ is split into two disjoint nonempty
open sets $A'$ and $B'$ with $x \in A'$. By extremal disconnectedness,
$W = U_0 \cap \overline{A'}$ lies in $\mathcal{C}$, so $B' \subseteq Q \subseteq W
\subseteq \overline{A'}$. Because $B'$ is open and nonempty, $B'$ meets $A'$, a
contradiction.

Thus $Q$ is an open connected neighbourhood of $x$ inside $U_0$. $\blacksquare$
