---
name: A countable $\pi$-base of isolated singletons in strongly Choquet Rothberger spaces
kind: implication
hypotheses: [strongly-choquet, semi-hausdorff, rothberger, countable-chain-condition]
conclusion: countable-pi-weight
status: lean
lean: TopologyByExample.CountablePiWeight.of_choquet_semiHausdorff
---
## Statement

A [strongly Choquet](../properties/strongly-choquet.md)
[semi-Hausdorff](../properties/semi-hausdorff.md)
[Rothberger](../properties/rothberger.md) space satisfying the
[countable chain condition](../properties/countable-chain-condition.md)
has [countable $\pi$-weight](../properties/countable-pi-weight.md).

## Proof

Each nonempty open set contains a
[nonempty open subset](choquet-rothberger-regular-open-region.md)
$W$ lying in all regular open neighbourhoods of some point $p$.
Semi-Hausdorff separation forces $W=\{p\}$. Thus the open singletons
form a $\pi$-base. They are pairwise disjoint, so there are at most
countably many. $\blacksquare$
