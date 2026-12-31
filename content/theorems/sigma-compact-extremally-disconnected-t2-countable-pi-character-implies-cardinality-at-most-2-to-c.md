---
name: 'σ-compact extremally disconnected Hausdorff spaces of countable $\pi$-character have cardinality at most $2^{\mathfrak{c}}$'
kind: implication
hypotheses:
  - countable-pi-character
  - extremally-disconnected
  - sigma-compact
  - t2
conclusion: cardinality-at-most-2-to-c
status: lean
lean: TopologyByExample.card_le_two_pow_continuum_of_sigmaCompact_of_extremallyDisconnected_of_t2_of_piChar
---
## Statement

Every [$\sigma$-compact](../properties/sigma-compact.md), [extremally disconnected](../properties/extremally-disconnected.md), [Hausdorff](../properties/t2.md) space with [countable $\pi$-character](../properties/countable-pi-character.md) has [cardinality at most $2^{\mathfrak{c}}$](../properties/cardinality-at-most-2-to-c.md).

## Proof

Let $X$ be such a space. Then $X$ satisfies [the countable chain condition](sigma-compact-extremally-disconnected-countable-pi-character-implies-countable-chain-condition.md).

For each $x \in X$, fix a countable local $\pi$-base $\mathcal{B}_x$ of nonempty open sets at $x$. For any subset $E \subseteq X$, write $\mathcal{F}(E) = \bigcup_{x \in E} \mathcal{B}_x$. Construct sets $D_\alpha \subseteq X$ by transfinite recursion over $\alpha < \omega_1$: set $E_\alpha = \bigcup_{\beta < \alpha} D_\beta$, and form $D_\alpha$ by adding to $E_\alpha$ one chosen point from $X \setminus \overline{\bigcup \mathcal{A}}$ for every countable subfamily $\mathcal{A} \subseteq \mathcal{F}(E_\alpha)$ whose union is not dense in $X$.

By transfinite induction, $|D_\alpha| \le \mathfrak{c}$ for every $\alpha < \omega_1$: since $\alpha < \omega_1$ is countable, $|E_\alpha| \le \aleph_0 \cdot \mathfrak{c} = \mathfrak{c}$, so $|\mathcal{F}(E_\alpha)| \le \mathfrak{c} \cdot \aleph_0 = \mathfrak{c}$. Every countable (possibly finite or empty) subfamily of $\mathcal{F}(E_\alpha)$ is the image of the non-$\bot$ values of a map $\mathbb{N} \to \mathcal{F}(E_\alpha) \sqcup \{\bot\}$, so there are at most $(\mathfrak{c} + 1)^{\aleph_0} = \mathfrak{c}$ such subfamilies, giving $|D_\alpha| \le \mathfrak{c} + \mathfrak{c} = \mathfrak{c}$. Let $D = \bigcup_{\alpha < \omega_1} D_\alpha$ and $\mathcal{F} = \mathcal{F}(D)$. Then $|D| \le \aleph_1 \cdot \mathfrak{c} = \mathfrak{c}$ and $|\mathcal{F}| \le \mathfrak{c}$.

We claim that every nonempty clopen set $C \subseteq X$ meets $D$. Suppose not, and let $\mathcal{A}$ be a maximal pairwise disjoint subfamily of $\{P \in \mathcal{F} : P \cap C = \emptyset\}$. By the countable chain condition, $\mathcal{A}$ is countable. For each $P \in \mathcal{A}$, choose $\alpha_P < \omega_1$ and $x_P \in D_{\alpha_P}$ with $P \in \mathcal{B}_{x_P}$. Since every countable subset of $\omega_1$ has an upper bound $\gamma < \omega_1$, setting $\alpha = \gamma + 1 < \omega_1$ (or $\alpha = 0$ if $\mathcal{A} = \emptyset$) gives $\alpha_P < \alpha$ for all $P \in \mathcal{A}$, so $\mathcal{A} \subseteq \mathcal{F}(E_\alpha)$. Since $C$ is a nonempty open set disjoint from $\bigcup \mathcal{A}$, the complement $X \setminus \overline{\bigcup \mathcal{A}}$ is nonempty, so the recursion placed some point $x \in D_\alpha \subseteq D$ in $X \setminus \overline{\bigcup \mathcal{A}}$. As $C \cap D = \emptyset$, the set $O = X \setminus (\overline{\bigcup \mathcal{A}} \cup C)$ is an open neighbourhood of $x$. Pick $Q \in \mathcal{B}_x \subseteq \mathcal{F}$ with $Q \subseteq O$; then $Q$ is nonempty, disjoint from $C$, and disjoint from every member of $\mathcal{A}$, contradicting maximality.

Now let $C \subseteq X$ be any clopen set, and let $\mathcal{A}$ be a maximal pairwise disjoint subfamily of $\{P \in \mathcal{F} : P \subseteq C\}$. Again $\mathcal{A}$ is countable, and $\overline{\bigcup \mathcal{A}} \subseteq C$ because $C$ is closed. If $U = C \setminus \overline{\bigcup \mathcal{A}}$ were nonempty, extremal disconnectedness makes $U$ clopen, so $U$ would contain a point $d \in D$; choosing $Q \in \mathcal{B}_d \subseteq \mathcal{F}$ with $Q \subseteq U$ would contradict maximality of $\mathcal{A}$. Hence $C = \overline{\bigcup \mathcal{A}}$.

Thus the number of clopen subsets of $X$ is at most the number of countable subfamilies of $\mathcal{F}$, which is at most $(\mathfrak{c} + 1)^{\aleph_0} = \mathfrak{c}$. Finally, in an extremally disconnected Hausdorff space, distinct points $x, y$ have disjoint open neighbourhoods $U, V$, and the clopen set $\overline{U}$ contains $x$ and misses $y$. Therefore $x \mapsto \{C \text{ clopen} : x \in C\}$ injects $X$ into the power set of the clopen algebra, yielding $|X| \le 2^{\mathfrak{c}}$. $\blacksquare$
