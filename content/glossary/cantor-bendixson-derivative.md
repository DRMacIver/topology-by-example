---
name: Cantor–Bendixson derivative
aliases: [Cantor-Bendixson derivative, Cantor-Bendixson rank, derived set, isolated point, limit point, accumulation point, perfect set, perfect kernel]
topics: [metric-and-polish, order-and-domain]
summary: The transfinite process of repeatedly removing isolated points from a topological space, together with derived sets, rank, and perfect kernels.
---
## Definition

Let $X$ be a topological space and $A \subseteq X$.

- A point $x \in X$ is a **limit point** (or **accumulation point**) of $A$ if every neighbourhood of $x$ contains a point of $A \setminus \{x\}$.
- A point $x \in A$ is an **isolated point** of $A$ if $\{x\}$ is open in the subspace $A$ (that is, $x$ is not a limit point of $A$).
- The **derived set** $A'$ of $A$ is the set of all limit points of $A$ in $X$; when $A$ is closed (in particular when $A = X$), $A'$ is obtained from $A$ by deleting all isolated points of $A$.
- A subset $P \subseteq X$ is a **perfect set** if $P$ is closed and has no isolated points (that is, $P = P'$).

## Transfinite derivatives and rank

By transfinite recursion over the [ordinals](ordinal-and-cofinality.md), the **Cantor–Bendixson derivatives** $X^{(\alpha)}$ of $X$ are defined by:
$$X^{(0)} = X, \qquad X^{(\alpha+1)} = (X^{(\alpha)})', \qquad X^{(\lambda)} = \bigcap_{\alpha < \lambda} X^{(\alpha)} \text{ for limit ordinals } \lambda.$$
This decreasing chain of closed sets eventually stabilises at some ordinal $\alpha$ with $X^{(\alpha+1)} = X^{(\alpha)}$. The stationary set $X^{(\alpha)}$ is the **perfect kernel** of $X$ (its largest perfect subset).

A space $X$ is [scattered](../properties/scattered.md) if and only if its perfect kernel is empty, meaning $X^{(\alpha)} = \emptyset$ for some ordinal $\alpha$. For a scattered space, the least ordinal $\alpha$ with $X^{(\alpha)} = \emptyset$ is its **Cantor–Bendixson rank** (see [finite Cantor–Bendixson rank](../properties/finite-cantor-bendixson-rank.md)). By the Cantor–Bendixson theorem, every [second-countable](../properties/second-countable.md) space decomposes into a countable scattered part and a perfect kernel.
