---
name: Compact scattered spaces are sequentially compact
kind: implication
hypotheses:
  - compact
  - scattered
conclusion: sequentially-compact
status: lean
lean: TopologyByExample.OpenProblemTheorems.seqCompactSpace_of_compact_scattered
---
## Statement

Every [compact](../properties/compact.md) [scattered](../properties/scattered.md) space is [sequentially compact](../properties/sequentially-compact.md).

## Proof

Let $(u_n)_{n \in \mathbb{N}}$ be a sequence in $X$. Consider the collection $\mathcal{S}$ of closed subsets $K \subseteq X$ such that every subsequence of $(u_n)$ has a cluster point in $K$. Because $X$ is compact, $X \in \mathcal{S}$, and the intersection of any decreasing chain in $\mathcal{S}$ lies in $\mathcal{S}$ since for each subsequence the set of its cluster points is closed and meets every member of the chain in a compact closed set. By Zorn's lemma, $\mathcal{S}$ has a minimal element $K$. Since $K$ is nonempty and $X$ is scattered, $K$ has an isolated point $x$; choose an open set $V \ni x$ with $V \cap K = \{x\}$. By minimality of $K$, the closed set $K \setminus V$ does not belong to $\mathcal{S}$, so some subsequence $(u_{\varphi(n)})$ has no cluster point in $K \setminus V$. Every further subsequence of $(u_{\varphi(n)})$ still has a cluster point in $K$, which must therefore lie in $V \cap K = \{x\}$. Consequently $(u_{\varphi(n)})$ converges to $x$: if it frequently left an open neighbourhood $W$ of $x$, the extracted subsequence would have a cluster point in $K \setminus W$ and hence not equal to $x$, a contradiction. $\blacksquare$
