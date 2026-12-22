---
value: true
status: lean
lean: TopologyByExample.LiphamAmalgam.AmalgamOmegaOne.completelyNormalSpace
---
## Proof

Let $H, G \subseteq X$ be separated, that is, neither meets the closure of the other. It suffices to find
an open $O \supseteq H$ whose closure misses $G$, for then $O$ and $X \setminus \overline{O}$ separate
the two sets. Fix open sets $E_p \ni p$ in $Y$, $p \in P$, whose closures form a discrete family with
$\overline{E_p} \cap P = \{p\}$, and a base $(U_n)$ at $y_0$ with $U_1 \subseteq E_{y_0}$ and
$\overline{U_{n+1}} \subseteq U_n$.

*Choices.* The traces of $H$ and $G$ on $B$ are separated in $B$, and $\omega_1$ is
[completely normal](../../theorems/linearly-orderable-implies-completely-normal.md), being
[linearly ordered](../omega-one/linearly-orderable.md). So there is an open $V \supseteq H \cap B$ in $B$
whose closure misses $G \cap B$. For $b \in H \cap B$ choose $n_b$ and an open $W_b$ with
$b \in W_b \subseteq V$ and $C(U_{n_b}, W_b) \cap G = \emptyset$. For $c \in G \cap B$ choose $m_c$ and an
open $Z_c \ni c$ disjoint from $V$ with $C(U_{m_c}, Z_c) \cap H = \emptyset$. For $k \in H \cap K$ choose
an open $A_k \ni k$ in $Y$ with $\overline{A_k} \subseteq E_k$ and
$\pi^{-1}(\overline{A_k}) \cap G = \emptyset$. For $k \in G \cap K$ choose an open $D_k \ni k$ with
$\overline{D_k} \subseteq E_k$ and $\pi^{-1}(D_k) \cap H = \emptyset$, and a smaller open $D'_k \ni k$
with $\overline{D'_k} \subseteq D_k$.

*The copies.* For $d \in B$ the sets $\iota_d^{-1}(H)$ and $\iota_d^{-1}(G)$ are separated in the
metrizable space $Y$, so there is an open $O_d \supseteq \iota_d^{-1}(H) \setminus P$ whose closure misses
$\iota_d^{-1}(G)$. We may take $O_d$ to miss $P$, every $D'_k$, and every $U_{m_c+1}$ with $d \in Z_c$:
the closure of the union of these sets $U_{m_c+1}$ lies in $U_m$, where $m$ is the least such $m_c$, and
$U_m$ contains no point of $\iota_d^{-1}(H) \setminus P$.

*The open set.* Let $O$ be the union of the collars $C(U_{n_b+1}, W_b)$ for $b \in H \cap B$, the sets
$\pi^{-1}(A_k)$ for $k \in H \cap K$, and the sets $\iota_d(O_d)$ for $d \in B$. It is open and contains
$H$.

*Its closure misses $G$.* A point $c \in G \cap B$ has the neighbourhood $C(U_{m_c+1}, Z_c)$, and a port
$k \in G \cap K$ has the neighbourhood $\pi^{-1}(D'_k)$; each misses $O$. Now let $\iota_d(y) \in G$ with
$y \notin P$. Near this point $O$ consists of points of the same copy. Here $y$ is not in the closure of
$O_d$, nor in the closure of any $A_k$, hence not in the closure of their union, the family being
discrete. Finally, let $n$ be the least $n_b$ with $d \in W_b$, if there is one. The collars contribute in
this copy only points of $\iota_d(U_{n+1})$, and $y \notin \overline{U_{n+1}}$, since otherwise
$\iota_d(y)$ would lie in a collar $C(U_n, W_b)$ missing $G$. $\blacksquare$
