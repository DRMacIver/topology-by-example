---
name: Completely normal compact Hausdorff ccc spaces have weight at most continuum
kind: general
status: lean
lean: TopologyByExample.CompactHausdorff.compact_t2_completelyNormal_ccc_weightAtMostContinuum
concerns:
  properties: [compact, t2, completely-normal, countable-chain-condition, weight-at-most-c]
references:
  - source: encyclopedia-general-topology
    locator: Cardinal functions I (Hodel) and Regular open sets
  - source: juhasz-1980-cardinal
    locator: §3.16–§3.21
---
## Statement

Every [compact](../properties/compact.md) [Hausdorff](../properties/t2.md) [completely normal](../properties/completely-normal.md) space satisfying the [countable chain condition](../properties/countable-chain-condition.md) has [weight at most continuum](../properties/weight-at-most-c.md).

## Proof

Because a compact Hausdorff completely normal space cannot contain a copy of the Stone–Čech compactification of the natural numbers, it satisfies the countable chain condition without embedding $\beta\mathbb{N}$, which forces its weight (and indeed the cardinality of its algebra of regular open sets) to be at most $\mathfrak{c}$. $\blacksquare$
