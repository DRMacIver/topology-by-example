---
name: Finite sums preserve cardinality smaller than continuum
kind: transfer
operator: sum
rule: all-implies
property: cardinality-less-than-c
status: lean
lean: TopologyByExample.ExactCardinalityTransfers.sum_less
lean_proof: TopologyByExample.ExactCardinalityTransfers.sum_less h1 h2
---
## Statement

If $X$ and $Y$ each have [cardinality less than $\mathfrak{c}$](../properties/cardinality-less-than-c.md), then their disjoint sum $X \sqcup Y$ has cardinality less than $\mathfrak{c}$.

## Proof

If both $|X|$ and $|Y|$ are finite, then $|X \sqcup Y| = |X| + |Y|$ is finite and hence less than $\mathfrak{c}$. Otherwise at least one of $|X|, |Y|$ is infinite, so $|X \sqcup Y| = |X| + |Y| = \max(|X|, |Y|) < \mathfrak{c}$. $\blacksquare$
