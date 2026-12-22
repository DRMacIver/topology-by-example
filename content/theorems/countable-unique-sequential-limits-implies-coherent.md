---
name: Countable spaces with unique sequential limits are coherent
kind: implication
hypotheses: [countable, unique-sequential-limits]
conclusion: coherent
status: lean
lean: TopologyByExample.coherentSpace_of_countable_of_uniqueSequentialLimitsSpace
---
## Statement

Every [countable](../properties/countable.md) space with
[unique sequential limits](../properties/unique-sequential-limits.md) is
[coherent](../properties/coherent.md).

## Proof

Let $K$ and $L$ be compact subsets of $X$. Because $X$ is countable, $K \cap L$
is Lindelöf, so it suffices to show that every sequence $(s_n)$ in $K \cap L$
has a cluster point in $K \cap L$. Because $X$ is countable, a diagonal
construction extracts a subsequence $(s_{n_k})$ such that whenever $y \in X$ is
a cluster point of $(s_{n_k})$, the subsequence $(s_{n_k})$ actually converges
to $y$. By compactness of $K$ and $L$, $(s_{n_k})$ has a cluster point $a \in K$
and a cluster point $b \in L$. Then $s_{n_k} \to a$ and $s_{n_k} \to b$, so
$a = b \in K \cap L$ by uniqueness of sequential limits. Hence $K \cap L$ is
countably compact and Lindelöf, therefore compact. $\blacksquare$
