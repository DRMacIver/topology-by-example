---
name: A countable $\pi$-base in semiregular $R_0$ strongly Choquet Rothberger spaces
kind: implication
hypotheses: [strongly-choquet, semiregular, r0, rothberger, countable-chain-condition]
conclusion: countable-pi-weight
status: lean
lean: TopologyByExample.CountablePiWeight.of_choquet_semiregular
---
## Statement

A [strongly Choquet](../properties/strongly-choquet.md)
[semiregular](../properties/semiregular.md) [$R_0$](../properties/r0.md)
[Rothberger](../properties/rothberger.md) space satisfying the
[countable chain condition](../properties/countable-chain-condition.md)
has [countable $\pi$-weight](../properties/countable-pi-weight.md).

## Proof

Each nonempty open set contains a
[nonempty open subset](choquet-rothberger-regular-open-region.md)
$W$ lying in all regular open neighbourhoods of some point $p$.
By semiregularity, every open neighbourhood of $p$ contains $W$.
Thus $p$ belongs to the closure of each singleton in $W$. By $R_0$
every open set meeting $W$ contains $p$ and therefore contains $W$.
Two such sets $W$ that meet must coincide. They form a pairwise
disjoint $\pi$-base, hence a countable one. $\blacksquare$
