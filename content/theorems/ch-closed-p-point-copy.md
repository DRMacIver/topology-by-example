---
name: A closed remainder copy making a prescribed point a P-point
kind: general
status: lean
axioms: [ch]
lean: TopologyByExample.StoneCechRemainder.exists_closed_pPoint_copy
references:
  - {source: van-mill-1986-puncture, locator: 'Lemma and proof, pp. 81–82'}
concerns:
  spaces: [stone-cech-remainder]
---
## Statement

Assume the [continuum hypothesis](../axioms/ch.md). For every $p \in \mathbb{N}^*$ there is a closed subspace $K \subseteq \mathbb{N}^*$ containing $p$ such that $K \cong \mathbb{N}^*$ and $p$ is a [P-point](ch-p-point-homogeneity.md) of $K$ (with respect to neighbourhoods in the subspace $K$).

## Proof

If $p$ is already a P-point of $\mathbb{N}^*$, take $K = \mathbb{N}^*$. Otherwise, $p$ has a countable family of neighbourhoods whose intersection is not a neighbourhood of $p$. Since $\mathbb{N}^*$ is zero-dimensional, refine these to clopen neighbourhoods $W_n$ of $p$; then $U = \bigcup_{n \in \mathbb{N}} (\mathbb{N}^* \setminus W_n)$ is a countable union of clopen sets with $p \in \overline{U} \setminus U$.

Under CH, $\mathbb{N}^*$ has $\mathfrak{c} = \aleph_1$ clopen sets, so we may enumerate all clopen neighbourhoods of $p$ as $(C_\alpha)_{\alpha < \omega_1}$. We recursively choose pairwise disjoint nonempty clopen sets $E_\alpha \subseteq \mathbb{N}^*$ avoiding $\overline{U}$ such that
$$E_\alpha \subseteq \bigcap_{\beta \le \alpha} C_\beta.$$
At stage $\alpha < \omega_1$, the union $\bigcup_{\beta < \alpha} E_\beta$ is a countable union of clopen sets disjoint from $U$. Because $\mathbb{N}^*$ is an F-space (disjoint countable unions of clopen sets have disjoint closures), $\overline{\bigcup_{\beta < \alpha} E_\beta}$ is disjoint from $\overline{U}$, and in particular does not contain $p$. Therefore
$$G_\alpha = \left(\bigcap_{\beta \le \alpha} C_\beta\right) \cap (\mathbb{N}^* \setminus U) \cap \left(\mathbb{N}^* \setminus \overline{\bigcup_{\beta < \alpha} E_\beta}\right)$$
is a $G_\delta$ set containing $p$. In $\mathbb{N}^*$, every nonempty $G_\delta$ set has nonempty interior, so we can choose a nonempty clopen set $E_\alpha \subseteq G_\alpha$. Because $E_\alpha$ is open and disjoint from $U$, it is also disjoint from $\overline{U}$.

Put $Y = \overline{\bigcup_{\alpha < \omega_1} E_\alpha}$. We claim that $Y \cap \overline{U} = \{p\}$ and that $p$ is a P-point of $Y$. Every clopen neighbourhood $C_\alpha$ of $p$ contains $E_\alpha$, so $p \in Y$. For any $y \in Y \setminus \{p\}$, choose $C_\mu$ excluding $y$; since $E_\alpha \subseteq C_\mu$ for all $\alpha \ge \mu$, the clopen neighbourhood $\mathbb{N}^* \setminus C_\mu$ of $y$ misses $\bigcup_{\alpha \ge \mu} E_\alpha$, so $y \in \overline{\bigcup_{\alpha < \mu} E_\alpha}$, which is disjoint from $\overline{U}$. Thus $Y \cap \overline{U} = \{p\}$. Now let $S \subseteq Y \setminus \{p\}$ be $\sigma$-compact (in particular, a countable union of compact subsets of $Y \setminus \{p\}$). Then $S$ misses $\overline{U}$; covering each compact piece by finitely many clopen sets disjoint from $\overline{U}$ enlarges $S$ to a countable union of clopen sets disjoint from $U$. By the F-space property, its closure misses $\overline{U}$ and hence avoids $p$, so $p$ is a P-point of $Y$.

Choose $x_\alpha \in E_\alpha$ for each $\alpha < \omega_1$, set $D = \{x_\alpha : \alpha < \omega_1\}$, and define
$$K = \overline{D} \setminus D.$$
Since each $E_\alpha$ is open and meets $D$ only at $x_\alpha$, we have $E_\alpha \cap \overline{D} = \{x_\alpha\}$, and hence $K = \overline{D} \setminus \bigcup_{\alpha < \omega_1} E_\alpha$ is closed in $\mathbb{N}^*$. Every $C_\alpha$ contains $x_\alpha \in D$, so $p \in \overline{D}$, while $p \notin D$ (as $D$ avoids $\overline{U}$), giving $p \in K$. Since $K \subseteq Y$, the point $p$ remains a P-point in $K$.

For any countably infinite subset $J \subseteq \omega_1$, the closure $\overline{\{x_\alpha : \alpha \in J\}}$ is homeomorphic to $\beta\mathbb{N}$: for any partition $J = J_0 \sqcup J_1$, the disjoint countable clopen unions $\bigcup_{\alpha \in J_0} E_\alpha$ and $\bigcup_{\alpha \in J_1} E_\alpha$ have disjoint closures (again by the F-space property), so a clopen set in $\mathbb{N}^*$ separates $\{x_\alpha : \alpha \in J_0\}$ from $\{x_\alpha : \alpha \in J_1\}$. Thus the discrete countable set $\{x_\alpha : \alpha \in J\}$ is $C^*$-embedded in its closure, identifying its closure with $\beta\mathbb{N}$ and its remainder $\overline{\{x_\alpha : \alpha \in J\}} \setminus \{x_\alpha : \alpha \in J\}$ with $\mathbb{N}^*$.

We verify the hypotheses of the [Parovičenko characterisation](parovicenko-characterization.md) for $K$. As a closed subspace of $\mathbb{N}^*$, $K$ is compact Hausdorff, zero-dimensional, of weight at most $\mathfrak{c}$, and inherits the property that disjoint countable unions of clopen sets have disjoint closures (from the F-space property of $\mathbb{N}^*$). Let $G$ be a nonempty $G_\delta$ subset of $K$.

*Case $p \in G$.* Since $p$ is a P-point of $K$, $G$ is a neighbourhood of $p$ in $K$. Any clopen neighbourhood $C_\mu$ of $p$ contains the remainder of the countably infinite set $\{x_{\mu + n} : n \in \mathbb{N}\}$, which is homeomorphic to $\mathbb{N}^*$ and hence infinite; thus $G$ has infinite interior in $K$.

*Case $y \in G \setminus \{p\}$.* Choose $C_\mu$ excluding $y$. Since $x_\alpha \in C_\mu$ for all $\alpha \ge \mu$, the clopen neighbourhood $\mathbb{N}^* \setminus C_\mu$ of $y$ meets $K$ in the same set as it meets $\overline{\{x_\alpha : \alpha < \mu\}} \setminus \{x_\alpha : \alpha < \mu\}$. Because $y$ belongs to this remainder, $\{x_\alpha : \alpha < \mu\}$ must be infinite, so this remainder is homeomorphic to $\mathbb{N}^*$; its open subset $K \setminus C_\mu$ therefore inherits the property that every nonempty $G_\delta$ set has infinite interior, giving $G$ infinite interior in $K$.

Under CH, the [Parovičenko characterisation](parovicenko-characterization.md) therefore yields $K \cong \mathbb{N}^*$. $\blacksquare$
