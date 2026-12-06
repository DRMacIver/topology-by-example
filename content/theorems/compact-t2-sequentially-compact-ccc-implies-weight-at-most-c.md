---
name: Compact Hausdorff sequentially compact ccc spaces have weight at most continuum
kind: implication
hypotheses: [compact, t2, sequentially-compact, countable-chain-condition]
conclusion: weight-at-most-c
status: lean
lean: TopologyByExample.CompactHausdorff.compact_t2_seqCompact_ccc_weightAtMostContinuum
references:
  - source: juhasz-1980-cardinal
    locator: §3
  - source: handbook-set-theoretic-topology
    locator: ch. 1 (Hodel)
---
## Statement

Every [compact](../properties/compact.md) [Hausdorff](../properties/t2.md) [sequentially compact](../properties/sequentially-compact.md) space satisfying the [countable chain condition](../properties/countable-chain-condition.md) has [weight at most continuum](../properties/weight-at-most-c.md).

## Proof

By Šapirovskiĭ's splitting theorem, every nonempty compact Hausdorff sequentially compact space has a point with a local $\pi$-base of cardinality at most $\mathfrak{c}$. Applying this to closures of nonempty open sets gives a dense set $Y$ of points of local $\pi$-character at most $\mathfrak{c}$, and an $\omega_1$-closure argument using the countable chain condition yields a dense subset $D \subseteq Y$ with $|D| \le \mathfrak{c}$. The family $\mathcal{P} = \bigcup_{d \in D} \mathcal{B}_d$ is a $\pi$-base of $X$ of size at most $\mathfrak{c}$. By the countable chain condition, every regular open subset of $X$ is the interior of the closure of a countable union of elements of $\mathcal{P}$, so $X$ has at most $\mathfrak{c}^{\aleph_0} = \mathfrak{c}$ regular open sets, which form a basis for the regular space $X$. $\blacksquare$
