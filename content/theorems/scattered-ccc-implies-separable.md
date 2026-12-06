---
name: Scattered spaces with the countable chain condition are separable
kind: implication
hypotheses:
- scattered
- countable-chain-condition
conclusion: separable
status: lean
lean: TopologyByExample.CompactHausdorff.scattered_ccc_separable
---
## Statement

Every [scattered](../properties/scattered.md) space satisfying the [countable chain condition](../properties/countable-chain-condition.md) is [separable](../properties/separable.md).

## Proof

Let $D = \{x \in X : \{x\} \text{ is open}\}$ be the set of isolated points of $X$. Every nonempty open subset $U \subseteq X$ is nonempty, so by the scatteredness of $X$ it contains a point $x \in U$ that is isolated in $U$; since $U$ is open in $X$, the singleton $\{x\}$ is open in $X$ and thus $x \in D \cap U$. Therefore $D$ is dense in $X$. On the other hand, the singletons $\{\{x\} : x \in D\}$ form a pairwise disjoint family of nonempty open sets in $X$, so the countable chain condition forces $D$ to be countable. Hence $X$ has a countable dense subset. $\blacksquare$
