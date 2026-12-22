---
name: Under CH, small $\sigma$-compact extremally disconnected spaces satisfy the countable chain condition
kind: implication
hypotheses: [sigma-compact, extremally-disconnected, cardinality-at-most-2-to-c]
conclusion: countable-chain-condition
axioms: [ch]
status: lean
lean: TopologyByExample.ccc_of_ch_sigmaCompact_extremallyDisconnected_cardinality
---
## Statement

Assume the [continuum hypothesis](../axioms/ch.md). Every
[$\sigma$-compact](../properties/sigma-compact.md),
[extremally disconnected](../properties/extremally-disconnected.md) space of
[cardinality at most $2^{\mathfrak c}$](../properties/cardinality-at-most-2-to-c.md)
satisfies the [countable chain condition](../properties/countable-chain-condition.md).

## Proof

Write $X = \bigcup_{n \in \mathbb{N}} K_n$ with each $K_n$ compact. Suppose $S$ is an uncountable pairwise disjoint family of nonempty open subsets of $X$. Since every member of $S$ meets some $K_n$, by the pigeonhole principle some $K_n$ meets uncountably many members $S' \subseteq S$. Choose $f(V) \in V \cap K_n$ for each $V \in S'$.

For every ultrafilter $p$ on $S'$, compactness of $K_n$ provides a limit $x_p \in K_n$ of $f$ along $p$. If $p \ne q$, choose $A \in p$ with $S' \setminus A \in q$; then $\bigcup A$ and $\bigcup (S' \setminus A)$ are disjoint open sets in $X$, so extremal disconnectedness makes their closures disjoint, forcing $x_p \ne x_q$. Hence $|X| \ge 2^{2^{|S'|}} \ge 2^{2^{\aleph_1}} = 2^{2^{\mathfrak c}} > 2^{\mathfrak c}$ under the continuum hypothesis, a contradiction. $\blacksquare$
