---
name: Under CH, small compact extremally disconnected spaces satisfy the countable chain condition
kind: implication
hypotheses: [compact, extremally-disconnected, cardinality-at-most-2-to-c]
conclusion: countable-chain-condition
axioms: [ch]
status: lean
lean: TopologyByExample.ccc_of_ch_compact_extremallyDisconnected_cardinality
---
## Statement

Assume the [continuum hypothesis](../axioms/ch.md). Every
[compact](../properties/compact.md),
[extremally disconnected](../properties/extremally-disconnected.md) space of
[cardinality at most $2^{\mathfrak c}$](../properties/cardinality-at-most-2-to-c.md)
satisfies the [countable chain condition](../properties/countable-chain-condition.md).

## Proof

Let $S$ be a pairwise disjoint family of nonempty open subsets of $X$.
Choose $f(V)\in V$ for each $V\in S$. For every ultrafilter $p$ on $S$,
compactness gives a limit $x_p$ of $f$ along $p$. Whenever $A\in p$,
every neighbourhood of $x_p$ meets $\bigcup A$.

If $p\ne q$, choose $A\in p$ with $S\setminus A\in q$. The unions of
these two subfamilies are disjoint open sets. Their closures are disjoint
by extremal disconnectedness, so $x_p\ne x_q$.

If $S$ were uncountable, the number of ultrafilters on $S$ would therefore give
$$
|X|\ge 2^{2^{|S|}}\ge 2^{2^{\aleph_1}}
= 2^{2^{\mathfrak c}}>2^{\mathfrak c},
$$
contrary to the cardinality bound.
