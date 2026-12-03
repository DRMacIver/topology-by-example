---
name: Paracompactness under the continuum hypothesis
status: lean
lean: TopologyByExample.BoxRealPower.paracompact_of_ch
axioms: [ch]
references:
  - {source: steen-seebach-2e, locator: "Appendix, note 109, pp. 224–225"}
---
## Statement

Assuming the [continuum hypothesis](../../../axioms/ch.md), the countable box product $X$ of the
reals is paracompact.

## Proof

We pass to the quotient space $Q$ obtained from $X$ by identifying two sequences whenever they
differ in only finitely many coordinates, and let $q : X \to Q$ be the quotient map. For any
sequence of subsets $U = (U_n)_{n \in \mathbb{N}}$ of $\mathbb{R}$, define the *eventual box*
$$E(U) = \{x \in X : \exists N \in \mathbb{N}\ \forall n \ge N,\ x(n) \in U_n\}.$$
Every set $E(U)$ is saturated with respect to $q$ (changing finitely many coordinates preserves
membership).

*Open and closed eventual boxes.* If each $U_n$ is open in $\mathbb{R}$, then
$E(U) = \bigcup_{N \in \mathbb{N}} \bigl(\mathbb{R}^N \times \prod_{n \ge N} U_n\bigr)$ is a
union of basic open boxes and is therefore open in $X$. If each $U_n$ is closed in $\mathbb{R}$,
then $E(U)$ is closed in $X$: given $x \notin E(U)$, the set $J_x = \{n \in \mathbb{N} : x(n) \notin U_n\}$
is infinite, and the open box restricting every $n \in J_x$ to the open set $\mathbb{R} \setminus U_n$
(leaving all other coordinates unrestricted) contains $x$ and misses $E(U)$.

*Countable intersections and clopen base in $Q$.* Countable intersections of open subsets of $Q$
are open. Indeed, let $(W_k)_{k \in \mathbb{N}}$ be open in $Q$ and let $q(x) \in \bigcap_k W_k$.
For each $k \in \mathbb{N}$, since $q^{-1}(W_k)$ is open in $X$, choose an open box
$\prod_{n \in \mathbb{N}} U_{k, n}$ about $x$ contained in $q^{-1}(W_k)$. Set
$V_n = \bigcap_{k \le n} U_{k, n}$ for each $n \in \mathbb{N}$. Then each $V_n$ is open in
$\mathbb{R}$ and contains $x(n)$, so $E(V)$ is a saturated open set containing $x$. Moreover, for
any $y \in E(V)$ and any $k \in \mathbb{N}$, modifying finitely many initial coordinates of $y$ to
agree with $x$ places the modified sequence in $\prod_{n \in \mathbb{N}} U_{k, n} \subseteq q^{-1}(W_k)$,
so $y \in q^{-1}(W_k)$ by saturation. Hence $q(E(V))$ is an open neighbourhood of $q(x)$ inside
$\bigcap_k W_k$.

Furthermore, $Q$ has a base of clopen sets. Given an open neighbourhood $W$ of $q(x)$ in $Q$,
choose closed bounded intervals $[a_n, b_n]$ with $a_n < x(n) < b_n$ such that
$\prod_{n \in \mathbb{N}} [a_n, b_n] \subseteq q^{-1}(W)$. Then $E(([a_n, b_n])_n)$ is a saturated
closed subset of $q^{-1}(W)$ containing the saturated open neighbourhood $E(((a_n, b_n))_n)$ of $x$.
Repeating this construction inductively yields saturated open sets $G_k$ and saturated closed sets
$F_k$ containing $x$ with $F_{k+1} \subseteq G_k \subseteq F_k \subseteq q^{-1}(W)$. Their common
intersection $H = \bigcap_k F_k = \bigcap_k G_k$ is saturated, closed, and (by the countable
intersection property in $Q$) open, so $q(H)$ is a clopen neighbourhood of $q(x)$ contained in $W$.

*Disjoint clopen refinement of open covers of $Q$ under CH.* Since $q$ is surjective and
$|X| = \mathfrak{c}$, we have $|Q| \le \mathfrak{c}$. Under the continuum hypothesis, every open
cover of $Q$ has a refinement by clopen sets indexed by $\omega_1$, say $(C_\alpha)_{\alpha < \omega_1}$.
For each $\alpha < \omega_1$, set $P_\alpha = C_\alpha \setminus \bigcup_{\beta < \alpha} C_\beta$.
Because every initial segment $\{\beta : \beta < \alpha\}$ is countable and countable unions of
clopen sets in $Q$ are closed (the complement of a countable intersection of open sets), each
$P_\alpha$ is clopen. The sets $P_\alpha$ are pairwise disjoint and cover $Q$, since every point
lies in $C_\alpha$ for a least ordinal $\alpha < \omega_1$.

*Fibres and closedness of $q$.* Each fibre $q^{-1}(\{q(x)\})$ is the countable union over
$N \in \mathbb{N}$ of the sets $\{y \in X : \forall n \ge N,\ y(n) = x(n)\}$, each of which is
homeomorphic to $\mathbb{R}^N$ and hence Lindelöf; thus every fibre is Lindelöf.

To show that $q$ is a closed map, it suffices to show that if $G \subseteq X$ is open and contains
the fibre $q^{-1}(\{q(x)\})$, then $G$ contains a saturated open neighbourhood of $x$. For each
$N \in \mathbb{N}$, the set $K_N = \prod_{i < N} [x(i) - (N + 1), x(i) + (N + 1)] \subseteq \mathbb{R}^N$
is compact, and the map $(v, y) \mapsto (v(0), \dots, v(N - 1), y(N), y(N + 1), \dots)$ from
$\mathbb{R}^N \times X$ to $X$ is continuous and maps $K_N \times \{x\}$ into the fibre of $x$,
hence into $G$. By the tube lemma, there is an open box $\prod_{n \in \mathbb{N}} U_{N, n}$ about
$x$ such that replacing the first $N$ coordinates of any $y \in \prod_{n \in \mathbb{N}} U_{N, n}$
by any $v \in K_N$ produces a point of $G$. Define
$$W_n = (x(n) - 1, x(n) + 1) \cap \bigcap_{k \le n} U_{k, n}.$$
Each $W_n$ is open and contains $x(n)$, so $E(W)$ is a saturated open set containing $x$.

We verify that $E(W) \subseteq G$. Given $z \in E(W)$, choose $M$ such that $z(n) \in W_n$ for all
$n \ge M$, and choose $N \ge M$ large enough that $\sum_{i < M} |z(i) - x(i)| < N$. Then
$|z(i) - x(i)| \le N + 1$ for every $i < N$: for $i < M$ by choice of $N$, and for $M \le i < N$
because $z(i) \in W_i$ gives $|z(i) - x(i)| < 1$. Let $y$ agree with $x$ on coordinates $i < N$
and with $z$ on coordinates $n \ge N$. Then $y \in \prod_{n \in \mathbb{N}} U_{N, n}$ (for $n < N$
as $x(n) \in U_{N, n}$, and for $n \ge N$ as $z(n) \in W_n \subseteq U_{N, n}$), and replacing the
first $N$ coordinates of $y$ by $(z(0), \dots, z(N - 1)) \in K_N$ recovers $z$. Hence $z \in G$, so
$q(E(W))$ is an open neighbourhood of $q(x)$ with $q^{-1}(q(E(W))) = E(W) \subseteq G$.

*Completion of the proof.* Let $\mathcal{U} = (U_\lambda)_{\lambda \in \Lambda}$ be an open cover
of $X$. Because $X$ is [completely regular](../completely-regular.md) and hence regular, for each
$x \in X$ choose an open neighbourhood $A_x$ of $x$ and an index $\lambda(x) \in \Lambda$ with
$\overline{A_x} \subseteq U_{\lambda(x)}$. Each fibre $q^{-1}(\{p\})$ ($p \in Q$) is Lindelöf, so
it is covered by countably many sets $(A_{e(p, n)})_{n \in \mathbb{N}}$. Since $q$ is closed, the
set $H_p = \{r \in Q : q^{-1}(\{r\}) \subseteq \bigcup_{n \in \mathbb{N}} A_{e(p, n)}\}$ is an
open neighbourhood of $p$ in $Q$.

By the CH refinement step, $(H_p)_{p \in Q}$ has a pairwise disjoint clopen refinement
$(P_\alpha)_{\alpha < \omega_1}$, with $P_\alpha \subseteq H_{p(\alpha)}$. The preimages
$C_\alpha = q^{-1}(P_\alpha)$ are pairwise disjoint clopen sets covering $X$, and each $C_\alpha$
is covered by the countable open family $(A_{e(p(\alpha), n)})_{n \in \mathbb{N}}$ whose closures
lie in $U_{\lambda(e(p(\alpha), n))}$. Applying the
[countable shrinking construction on clopen pieces](../../../theorems/clopen-countable-shrinking-refinement.md)
to each $C_\alpha$ yields a locally finite open cover of $C_\alpha$ refining $\mathcal{U}$ and
supported inside $C_\alpha$. Since the sets $C_\alpha$ are pairwise disjoint and open, the union of
these families over all $\alpha < \omega_1$ is a locally finite open refinement of $\mathcal{U}$.
$\blacksquare$
