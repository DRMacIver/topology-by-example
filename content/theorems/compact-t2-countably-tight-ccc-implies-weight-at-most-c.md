---
name: Compact Hausdorff countably tight ccc spaces have weight at most continuum
kind: implication
hypotheses: [compact, t2, countable-tightness, countable-chain-condition]
conclusion: weight-at-most-c
status: lean
lean: TopologyByExample.CompactHausdorff.compact_t2_countablyTight_ccc_weightAtMostContinuum
---
## Statement

Every [compact](../properties/compact.md) [Hausdorff](../properties/t2.md) [countably tight](../properties/countable-tightness.md) space satisfying the [countable chain condition](../properties/countable-chain-condition.md) has [weight at most continuum](../properties/weight-at-most-c.md).

## Proof

By Šapirovskiĭ's theorem, every compact Hausdorff space of countable tightness has a point with a countable local $\pi$-base in every nonempty closed subspace; combining this with the countable chain condition produces a dense subset of cardinality at most $\mathfrak{c}$ and shows that the family of regular open sets, which forms a basis for the topology, has cardinality at most $\mathfrak{c}^{\aleph_0} = \mathfrak{c}$. $\blacksquare$
