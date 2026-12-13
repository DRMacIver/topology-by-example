---
name: A disjoint sum has cardinality at most $2^{\mathfrak{c}}$ iff both summands do
kind: transfer
operator: sum
rule: iff-all
property: cardinality-at-most-2-to-c
status: lean
lean: TopologyByExample.CoreCardinalityTransfers.cardinalityAtMostTwoToContinuum_sum_iff
---
## Statement

The disjoint sum $X \sqcup Y$ has [cardinality at most $2^{\mathfrak{c}}$](../properties/cardinality-at-most-2-to-c.md) if and only if both $X$ and $Y$ have cardinality at most $2^{\mathfrak{c}}$.

## Proof

Writing $\kappa = 2^{\mathfrak{c}}$, we have $|X \sqcup Y| = |X| + |Y|$. If $|X| \le \kappa$ and $|Y| \le \kappa$, then $|X| + |Y| \le \kappa + \kappa = \kappa$. Conversely, $X$ and $Y$ each inject into $X \sqcup Y$, so $|X| \le |X \sqcup Y|$ and $|Y| \le |X \sqcup Y|$. $\blacksquare$
