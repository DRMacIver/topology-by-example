---
name: Multiplying a point preserves local injective path connectedness
kind: general
concerns: {properties: [locally-injectively-path-connected, t1]}
status: lean
lean: TopologyByExample.WithOrigins.locallyInjectivelyPathConnectedSpace
---
## Statement

Let $X$ be a [locally injectively path connected](../properties/locally-injectively-path-connected.md) [T₁](../properties/t1.md) space, let $p \in X$, and let $J$ be any index set. Form the quotient $Q$ of the disjoint sum $\bigsqcup_{i \in J} X$ by identifying the copies of each $x \ne p$ across all summands, leaving the copies of $p$ distinct. Then $Q$ is locally injectively path connected.

## Proof

For each $i \in J$, let $q_i : X \to Q$ be the canonical map from the $i$-th copy of $X$ into $Q$. Each $q_i$ is continuous and injective. Moreover, if $U \subseteq X$ is open, then the preimage of $q_i(U)$ in the disjoint sum is $U$ in the $i$-th summand and $U \setminus \{p\}$ in every other summand; since $X$ is T₁, $\{p\}$ is closed and $U \setminus \{p\}$ is open in $X$, so $q_i(U)$ is open in $Q$. Thus every $q_i$ is an open embedding, and the images $q_i(X)$ ($i \in J$) cover $Q$.

Let $y \in Q$ and let $W \subseteq Q$ be an open neighbourhood of $y$. Choose $i \in J$ and $x \in X$ with $q_i(x) = y$. Because $q_i^{-1}(W)$ is an open neighbourhood of $x$ in the locally injectively path connected space $X$, there is an [injectively path connected](../properties/injectively-path-connected.md) open neighbourhood $V$ of $x$ with $V \subseteq q_i^{-1}(W)$. Since $q_i$ is an open embedding, $q_i(V)$ is an injectively path connected open neighbourhood of $y$ contained in $W$. Hence $Q$ is locally injectively path connected. $\blacksquare$
