---
name: Compact topological groups satisfy the countable chain condition
kind: implication
hypotheses: [compact, admits-topological-group-structure]
conclusion: countable-chain-condition
status: lean
lean: TopologyByExample.compact_admitsGroup_implies_ccc
---
## Statement

Every [compact](../properties/compact.md) space that
[admits a topological group structure](../properties/admits-topological-group-structure.md)
satisfies the [countable chain condition](../properties/countable-chain-condition.md).

## Proof

If $X$ is empty, the only family of pairwise disjoint nonempty open subsets is
empty, hence countable. Otherwise, choose a compatible topological group
structure on $X$. Because $X$ is compact, it carries a left-invariant Borel Haar
probability measure $\mu$ with $\mu(X) = 1$ that assigns strictly positive
measure to every nonempty open set.

Let $\mathcal{U}$ be a family of pairwise disjoint nonempty open subsets of $X$.
For each positive integer $n$, let
$\mathcal{U}_n = \{U \in \mathcal{U} : \mu(U) \ge 1/n\}$. Since $\mu(U) > 0$ for
every $U \in \mathcal{U}$, we have $\mathcal{U} = \bigcup_{n \ge 1} \mathcal{U}_n$.
Every finite subfamily $\mathcal{F} \subseteq \mathcal{U}_n$ is pairwise
disjoint, so
$$|\mathcal{F}| \cdot \frac{1}{n} \le \sum_{U \in \mathcal{F}} \mu(U) = \mu\!\left(\bigcup \mathcal{F}\right) \le \mu(X) = 1,$$
showing that $|\mathcal{F}| \le n$. Hence each $\mathcal{U}_n$ is finite, and
$\mathcal{U}$ is countable as a countable union of finite sets. $\blacksquare$
