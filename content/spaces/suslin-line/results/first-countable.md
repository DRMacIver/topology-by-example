---
name: First countability
status: lean
lean: TopologyByExample.SuslinLine.firstCountableTopology
axioms:
- binary-souslin-tree
---
## Statement

The space $S$ is first countable.

## Proof

Fix $p \in S$. By Zorn's lemma, choose a maximal pairwise disjoint family $\mathcal{I}$ of nonempty open intervals $(l, r)$ with $l < r < p$. By the [countable chain condition](countable-chain-condition.md), $\mathcal{I}$ is countable. Its set of right endpoints $R = \{r : (l, r) \in \mathcal{I}\}$ is cofinal below $p$: if some $q < p$ lay above every $r \in R$, then density of $S$ would yield $u, v \in S$ with $q < u < v < p$, so $(u, v)$ could be adjoined to $\mathcal{I}$, contradicting maximality.

By the dual argument reversing the order, there is a countable set $L' \subseteq \{x \in S : x > p\}$ that is coinitial above $p$. Because $S$ has no endpoints, the open intervals $(r, l)$ with $r \in R$ and $l \in L'$ form a countable neighbourhood base at $p$. $\blacksquare$
