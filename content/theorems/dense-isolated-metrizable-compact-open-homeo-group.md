---
name: 'Metrizable spaces with a dense set of isolated points'
kind: general
concerns: {properties: [compact-open-homeo-group, metrizable, compact, discrete]}
status: lean
lean: TopologyByExample.CompactOpenShifts.compactSpace_of_dense_isolated
---
## Statement

Let $X$ be a [metrizable](../properties/metrizable.md) space whose isolated points are dense. If $X$ has a [compact-open topological homeomorphism group](../properties/compact-open-homeo-group.md), then $X$ is [compact](../properties/compact.md) or [discrete](../properties/discrete.md).

## Proof

Fix a metric for the topology. Suppose that $X$ is neither discrete nor compact. Let $p$ be a point that is not isolated.
Since the isolated points are dense, there is a sequence of isolated points converging to $p$, and passing to a subsequence we may assume that its
terms are distinct. As $X$ is metrizable and not compact, there is a sequence $(v_n)$ in $X$ without convergent subsequences. For each $n$ choose an isolated point
$w_n$ at distance less than $1/(n+1)$ from $v_n$. A convergent subsequence of $(w_n)$ would give a convergent subsequence of
$(v_n)$, so $(w_n)$ has none. Hence every point of $X$ has a neighbourhood that contains $w_n$ for only finitely many
$n$. In particular each value occurs only finitely often, and $(w_n)$ has a subsequence $(e_n)$ of distinct terms.
These two sequences show that [$X$ does not have a compact-open topological homeomorphism
group](isolated-sequences-not-compact-open-homeo-group.md). $\blacksquare$
