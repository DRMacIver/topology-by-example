---
name: Under $\mathsf{PFA}$, countably tight compact Hausdorff spaces of weight at
  most $\mathfrak{c}$ have cardinality at most $\mathfrak{c}$
kind: implication
hypotheses:
- compact
- t2
- countable-tightness
- weight-at-most-c
conclusion: cardinality-at-most-c
status: lean
axioms:
- pfa
lean: TopologyByExample.CompactHausdorff.pfa_compact_t2_countablyTight_weightAtMostContinuum_cardAtMostContinuum
lean_proof: "TopologyByExample.CompactHausdorff.pfa_compact_t2_countablyTight_weightAtMostContinuum_cardAtMostContinuum (TopologyByExample.SetTheory.PFAFor.base a1)"
references:
- source: dow-juhasz-2023
  locator: Lemma 2.2, Theorem 3.1, and Theorem 3.2
  note: single-step proper side-condition forcing bounding cardinality by countable
    powers of weight for regular Hausdorff spaces with countable free-set number under
    PFA
---
## Statement

Assume the [Proper Forcing Axiom](../axioms/pfa.md). Every [compact](../properties/compact.md) [Hausdorff](../properties/t2.md) [countably tight](../properties/countable-tightness.md) space of [weight at most $\mathfrak{c}$](../properties/weight-at-most-c.md) has [cardinality at most $\mathfrak{c}$](../properties/cardinality-at-most-c.md).

## Proof

More generally, under $\mathsf{PFA}$, every regular Hausdorff space $X$ with no uncountable free sequence satisfies $|X| \le w(X)^{\aleph_0}$; in a compact space, an $\omega_1$-free sequence $(x_\alpha)_{\alpha < \omega_1}$ violates countable tightness because compactness yields a point $z \in \bigcap_{\alpha < \omega_1} \overline{\{x_\gamma : \gamma \ge \alpha\}}$, which cannot lie in the closure of any countable subset of $\{x_\alpha : \alpha < \omega_1\}$.

Suppose for contradiction that a regular Hausdorff space $X$ admits an open basis $\mathcal{B}$ of cardinality at most $\mathfrak{c}$ and yet $|X| > \mathfrak{c}$. By transfinite recursion along $\omega_1$, build an increasing union $Y = \bigcup_{\alpha < \omega_1} Y_\alpha \subseteq X$ of size at most $\mathfrak{c}^{\aleph_0} = \mathfrak{c}$ such that $Y_0$ meets every nonempty countable intersection of members of $\mathcal{B}$ and each $Y_{\alpha + 1}$ meets $\bigcap_{n \in \mathbb{N}} \overline{A_n}$ whenever $(A_n)_{n \in \mathbb{N}}$ is a countable family of countable subsets of $Y_\alpha$ whose closures have nonempty intersection. Because $|Y| \le \mathfrak{c} < |X|$, choose $z \in X \setminus Y$. Using $\mathcal{B}$, $z$ belongs to the $G_\delta$-closure of $Y$.

If some subset $H \subseteq Y$ has $z$ in its $G_\delta$-closure while $z \notin \overline{S}$ for every countable $S \subseteq H$, a direct transfinite recursion of length $\omega_1$ chooses open neighbourhoods $V_\alpha$ of $z$ with $\overline{V_\alpha}$ disjoint from $\overline{\{x_\beta : \beta < \alpha\}}$ and points $x_\alpha \in (\bigcap_{\beta \le \alpha} V_\beta) \cap H$, producing an $\omega_1$-free sequence in $X$.

Otherwise, set $\mathcal{A} = \{A \subseteq Y : A \text{ countable and } z \in \overline{A}\}$. By construction of $Y$, every countable subfamily $\mathcal{A}_0 \subseteq \mathcal{A}$ has nonempty intersection $Z(\mathcal{A}_0) = \bigcap_{A \in \mathcal{A}_0} \overline{A} \cap Y$; by Hausdorffness and regularity, each $y \in Y$ admits an open neighbourhood $U_y$ and a set $A_y \in \mathcal{A}$ with $\overline{U_y} \cap \overline{A_y} = \emptyset$; and every $H \subseteq Y$ meeting $Z(\mathcal{A}_0)$ for all countable $\mathcal{A}_0 \subseteq \mathcal{A}$ has $z$ in its $G_\delta$-closure and hence contains some $A \in \mathcal{A}$.

Consider the partial order $\mathbb{P}$ of finite chains $p$ of countable side-condition models closed under $A_y$, finite tree pruning with respect to $\mathcal{A}$, and witnessing $\mathcal{A}$-subfamilies, ordered by end-extension and intermediate-insertion requirements $y(M) \in W(q, N) = \bigcap \{U_{y(K)} : K \in q,\; y(N) \in U_{y(K)}\}$ whenever $M \in p \setminus q$ sits below the least $N \in q$ above $M$. A backward tree-pruning argument along the top segment of any condition extending a master model shows that $\mathbb{P}$ is proper. Applying $\mathsf{PFA}$ to the $\aleph_1$ cofinal sets pushing the ordinal height of chains arbitrarily high yields a generic $\omega_1$-chain of models; applying Fodor’s pressing-down lemma to the largest model below each stage in its defining condition and passing to odd indices extracts an $\omega_1$-free sequence in $X$, a contradiction. $\blacksquare$
