---
name: Compact normal biconnected spaces are strongly connected
kind: implication
hypotheses: [compact, normal, biconnected]
conclusion: strongly-connected
status: lean
lean: TopologyByExample.stronglyConnectedSpace_of_compactSpace_of_normalSpace_of_biconnectedSpace
---
## Statement

Every [compact](../properties/compact.md) [normal](../properties/normal.md) [biconnected](../properties/biconnected.md) space is [strongly connected](../properties/strongly-connected.md).

## Proof

Let $X$ be compact, normal, and biconnected; in particular $X$ is connected (since [biconnected spaces are connected](biconnected-implies-connected.md)). Suppose for contradiction that there is a continuous map $f : X \to \mathbb{R}$ taking two distinct values, say $f(x_0) < f(x_1)$. Replacing $f$ by the continuous map $g(x) = (f(x) - f(x_0)) / (f(x_1) - f(x_0))$, we have $g(x_0) = 0$ and $g(x_1) = 1$.

*Claim: for any continuous $h : X \to \mathbb{R}$ with $h(u) = 0$ and $h(v) = 1$, and any $c \in (0, 1)$, the closed set $Y = h^{-1}((-\infty, c])$ contains a connected subset with at least two points.* Set $A = h^{-1}((-\infty, 0])$ and $B = h^{-1}(\{c\})$, both closed in $X$ and disjoint. Consider the family $\mathcal{S}$ of closed subsets $C \subseteq Y$ admitting no partition into disjoint closed sets $C \cap F_1$ and $C \cap F_2$ (with $F_1, F_2$ closed in $X$) such that $C \cap A \subseteq F_1$ and $C \cap B \subseteq F_2$.

First, $Y \in \mathcal{S}$. If $F_1, F_2$ were closed in $X$ with $Y \subseteq F_1 \cup F_2$, $(Y \cap F_1) \cap (Y \cap F_2) = \emptyset$, $A \subseteq F_1$, and $B \subseteq F_2$, then $U = Y \cap F_1$ would be closed in $X$ and also equal to $(X \setminus (Y \cap F_2)) \cap h^{-1}((-\infty, c))$, hence open in $X$. Since $u \in A \subseteq U$ and $v \notin Y \supseteq U$, this would contradict the connectedness of $X$.

Next, every nonempty chain $\mathcal{C} \subseteq \mathcal{S}$ ordered by reverse inclusion has a lower bound in $\mathcal{S}$, namely $K = \bigcap \mathcal{C}$. The set $K$ is closed and satisfies $K \subseteq Y$. Suppose $F_1, F_2$ are closed in $X$ with $K \subseteq F_1 \cup F_2$, $(K \cap F_1) \cap (K \cap F_2) = \emptyset$, $K \cap A \subseteq F_1$, and $K \cap B \subseteq F_2$. By normality of $X$, there exist disjoint open sets $U_1, U_2 \subseteq X$ with $K \cap F_1 \subseteq U_1$ and $K \cap F_2 \subseteq U_2$. Then $K \subseteq U_1 \cup U_2$, $K \cap A \subseteq U_1$, and $K \cap B \subseteq U_2$. Since $X$ is compact and $\mathcal{C}$ is a chain of closed sets, there exist $C_1, C_2, C_3 \in \mathcal{C}$ with $C_1 \subseteq U_1 \cup U_2$, $C_2 \cap A \subseteq U_1$, and $C_3 \cap B \subseteq U_2$. Letting $C$ be the smallest of $C_1, C_2, C_3$ under inclusion, the closed sets $C \setminus U_2$ and $C \setminus U_1$ form a disjoint closed partition of $C$ separating $C \cap A$ from $C \cap B$, contradicting $C \in \mathcal{S}$.

By Zorn's lemma, $\mathcal{S}$ has an inclusion-minimal element $K$. Both $K \cap A$ and $K \cap B$ are nonempty (otherwise $F_1 = \emptyset, F_2 = X$ or $F_1 = X, F_2 = \emptyset$ would violate $K \in \mathcal{S}$); since $A \cap B = \emptyset$, $K$ has at least two points. Moreover $K$ is connected: if $K$ were the union of two disjoint nonempty closed proper subsets $K_1, K_2$, minimality would give $K_1, K_2 \notin \mathcal{S}$, so $K_1$ and $K_2$ would each admit disjoint closed partitions $(K_1 \cap E_1, K_1 \cap E_2)$ and $(K_2 \cap G_1, K_2 \cap G_2)$ separating their traces on $A$ from their traces on $B$; their unions $(K_1 \cap E_1) \cup (K_2 \cap G_1)$ and $(K_1 \cap E_2) \cup (K_2 \cap G_2)$ would then partition $K$ and contradict $K \in \mathcal{S}$. This proves the claim.

Applying the claim to $g$ with $c = 1/3$ produces a connected subset $K_1 \subseteq g^{-1}((-\infty, 1/3])$ with at least two points. Applying the claim to $1 - g$ with $c = 1/3$ produces a connected subset $K_2 \subseteq g^{-1}([2/3, \infty))$ with at least two points. Since $K_1$ and $K_2$ are disjoint, this contradicts the theorem on [disjoint connected subsets of a biconnected space](disjoint-connected-subsets-of-biconnected.md). $\blacksquare$
