---
name: Coherent private extensions of pseudoradial spaces
kind: transfer
operator: private-extension
clauses:
  - [~arg1.pseudoradial, ~arg1.unique-sequential-limits, ~arg1.sequentially-compact, ~arg1.coherent, result.coherent]
status: lean
lean: TopologyByExample.PrivateExtension.coherent_of_pseudo
lean_proof: "fun h k l m ↦ by let := h; let := k; let := l; let := m; exact TopologyByExample.PrivateExtension.coherent_of_pseudo"
---
## Statement

Let $X$ be [pseudoradial](../properties/pseudoradial.md),
[sequentially compact](../properties/sequentially-compact.md) and [coherent](../properties/coherent.md) with
[unique sequential limits](../properties/unique-sequential-limits.md). Then its
[private extension](../operators/private-extension.md) $P(X)$ is coherent.

## Proof

*Convergent sequences.* If $y_n\to y$ in $X$, then $S=\{y\}\cup\{y_n:n\in\mathbb N\}$ is closed.
Indeed, let a transfinite sequence of points of $S$ converge to $z$. Pass to a cofinal subsequence
whose length is $1$, $\omega$ or an uncountable regular cardinal. In the last case some value occurs
cofinally often, because $S$ is countable, and the constant sequence at that value converges to $z$.
So in every case an ordinary sequence in $S$ converges to $z$. The set $S$ is compact and countable,
hence [sequentially compact](compact-countable-implies-sequentially-compact.md), so a subsequence converges
to a point of $S$. By uniqueness of limits this point is $z$. Pseudoradiality makes $S$ closed.
It follows that a compact set $C\subseteq X$ contains the limit $y$ of any sequence of its points:
$C\cap S$ is countable and compact, so a subsequence converges to a point of $C$, which is $y$.

*Leaves accumulate at the trace.* Let $K\subseteq P(X)$ be compact, and let $y_n\in\pi(K)$ be distinct with
$y_n\to y$ in $X$. Then $y\in K$. Otherwise the compact set $K\cap X$ contains only finitely
many $y_n$, by the previous paragraph. Discard these and let $S$ be the closed set above. The set
$K\cap\pi^{-1}(S)$ is compact and consists of leaves, which are isolated, so it is finite. But it
has a point over each $y_n$.

*Intersections.* Let $K$ and $L$ be compact saturated subsets of $P(X)$. Their traces on the closed
subspace $X$ are compact and saturated, so $K\cap L\cap X$ is compact. Let $U$ be an open set
containing it. If $(K\cap L)\setminus U$ were infinite, it would have points over distinct
$y_n\in X$, and sequential compactness lets us assume $y_n\to y$. By the previous paragraph
$y\in K\cap L\cap X\subseteq U$. Then $y_n\in U$ for large $n$, and $U$ contains
the whole fibre over $y_n$, a contradiction. So a finite subfamily of an open cover of $K\cap L$ that covers
$K\cap L\cap X$ leaves only finitely many points uncovered. $\blacksquare$
