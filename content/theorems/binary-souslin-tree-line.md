---
name: A normal binary Souslin tree gives a complete Suslin line
kind: general
status: lean
lean: TopologyByExample.SuslinLine.existsSuslinLine_of_binarySouslinTree
references:
- source: handbook-set-theoretic-topology
  locator: "Chapter 6 (Todorčević), Lemma 6.2 and Theorem 6.3, p. 266; Proposition 3.8, p. 252"
  note: "the tree-to-line correspondence and completion; the terminating-symbol construction below is an explicit version"
---
## Statement

If [a normal binary Souslin tree exists](../axioms/binary-souslin-tree.md), then there exists a conditionally complete dense linear order without endpoints whose order topology is [nonseparable](../properties/separable.md) and satisfies the [countable chain condition](../properties/countable-chain-condition.md).

## Proof

Let $T$ be a normal binary Souslin tree of binary sequences $t : \alpha \to \{0, 1\}$ with $\alpha < \omega_1$. Identify each node $t : \alpha \to \{0, 1\}$ with the transfinite sequence $\tilde{t} : \omega_1 \to \{-1, 0, 1\}$ defined by $\tilde{t}(\beta) = -1$ if $t(\beta) = 0$, $\tilde{t}(\beta) = 1$ if $t(\beta) = 1$ (for $\beta < \alpha$), and $\tilde{t}(\beta) = 0$ for $\beta \ge \alpha$. Order $T$ lexicographically by $\tilde{t}$.

*Density and cones.* For any node $t$ of length $\alpha$, its two immediate extensions $t^\frown 0$ and $t^\frown 1$ satisfy $t^\frown 0 < t < t^\frown 1$, because they agree with $t$ below $\alpha$ and have values $-1 < 0 < 1$ at $\alpha$. In particular, $T$ has no least or greatest element. Moreover, if $s < u$ in $T$ and $\beta$ is the least ordinal with $\tilde{s}(\beta) < \tilde{u}(\beta)$, then one of two cases holds:
- if $\tilde{s}(\beta) = -1$ and $\tilde{u}(\beta) \in \{0, 1\}$, then $\beta < \operatorname{len}(s)$ and every extension of $s^\frown 1$ agrees with $s$ up to $\operatorname{len}(s)$ and takes value $1$ at $\operatorname{len}(s)$, hence lies strictly between $s$ and $u$;
- if $\tilde{s}(\beta) = 0$ and $\tilde{u}(\beta) = 1$, then $\operatorname{len}(s) = \beta < \operatorname{len}(u)$ and every extension of $u^\frown 0$ agrees with $u$ up to $\operatorname{len}(u)$ and takes value $-1$ at $\operatorname{len}(u)$, hence lies strictly between $s$ and $u$.

In both cases, the open interval $(s, u)$ contains the full extension cone $\{w \in T : r \le_{\mathrm{ext}} w\}$ of some node $r \in T$. Therefore $T$ is densely ordered without endpoints, and every nonempty open subset of $T$ contains the extension cone of a node.

*Countable chain condition and nonseparability of $T$.* Given a family $\mathcal{U}$ of pairwise disjoint nonempty open subsets of $T$, pick for each $U \in \mathcal{U}$ a node $r_U$ whose extension cone lies inside $U$. Because the sets $U$ are pairwise disjoint, the nodes $r_U$ are pairwise distinct and pairwise incomparable in the tree order (if $r_U$ extended $r_V$, then $r_U$ would lie in both $U$ and $V$). Since $T$ has no uncountable antichains, $\mathcal{U}$ is countable.

To see that $T$ is not separable, let $D \subseteq T$ be countable. Because $\omega_1$ is regular, there is $\alpha < \omega_1$ strictly above the lengths of all nodes in $D$. Pick a node $r \in T$ of length $\alpha$. Every node $z$ in the nonempty open interval $(r^\frown 0, r^\frown 1)$ agrees with $r$ at all coordinates $\beta < \alpha$ (since $r^\frown 0$ and $r^\frown 1$ both do) and therefore cannot have length less than $\alpha$ (otherwise $\tilde{z}$ would take value $0$ at its length, contradicting $\tilde{z}(\gamma) = \tilde{r}(\gamma) \in \{-1, 1\}$ for $\gamma < \alpha$). Thus $(r^\frown 0, r^\frown 1)$ is disjoint from $D$, so $D$ is not dense.

*Completion.* Let $K$ be the Dedekind completion of $T$ (with endpoints $\bot$ and $\top$), and let $L = (\bot, \top) \subseteq K$ with the order topology. Since $T$ is densely ordered without endpoints, $L$ is a conditionally complete dense linear order without endpoints, and the canonical inclusion $T \hookrightarrow L$ is a topological embedding with dense image. Every family of pairwise disjoint nonempty open subsets of $L$ pulls back to a family of pairwise disjoint nonempty open subsets of $T$, so $L$ inherits the countable chain condition. Finally, if $L$ were separable, then as a separable linearly ordered space it would have a countable base (taking open intervals with endpoints in a countable dense set, since $L$ is densely ordered), so its subspace $T$ would also have a countable base and hence be separable, a contradiction. $\blacksquare$
