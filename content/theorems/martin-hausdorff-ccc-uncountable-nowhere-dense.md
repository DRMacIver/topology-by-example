---
name: 'If $\mathsf{MA}(\aleph_1)$, every uncountable set in a Hausdorff ccc space has an uncountable nowhere dense subset'
kind: general
concerns:
  properties: [t2, countable-chain-condition]
axioms: [martins-axiom-aleph-one]
status: lean
lean: TopologyByExample.NodecMartin.thin
references:
- source: kunen-1976-luzin-spaces
  locator: 'Theorem 0.0, p. 191'
  note: 'Stated under $\mathsf{MA}+\neg\mathrm{CH}$ for Hausdorff spaces with countably many isolated points.'
---
## Statement

Assume [$\mathsf{MA}(\aleph_1)$](../axioms/martins-axiom-aleph-one.md).
In a [Hausdorff](../properties/t2.md) space $X$ satisfying the
[countable chain condition](../properties/countable-chain-condition.md),
every uncountable set contains an uncountable subset
[nowhere dense](../glossary/meagre-and-nowhere-dense.md) in $X$.

## Proof

Only countably many points are isolated, since their open singletons
are pairwise disjoint. Apply the
[nonisolated points theorem](martin-hausdorff-nonisolated-subset.md)
after removing them. $\blacksquare$
