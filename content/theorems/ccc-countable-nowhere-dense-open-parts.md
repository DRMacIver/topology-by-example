---
name: 'An uncountable open part with no countable neighbourhoods'
kind: general
concerns:
  properties: [countable-chain-condition, countable]
status: lean
lean: TopologyByExample.NodecMartin.uniform
---
## Statement

Let $X$ be uncountable, with the countable chain condition and
with all nowhere dense subsets countable. Then some nonempty open
set $R$ has all its nonempty open subsets uncountable.

## Proof

Let $U$ be the union of all countable open sets. This
[open subspace has the countable chain condition](open-subspace-countable-chain-condition.md),
so it is [weakly Lindelöf](countable-chain-condition-implies-weakly-lindelof.md).
Hence some countable subfamily has union $W$ dense in $U$. Now
$W$ is countable and open, so $\overline W$ is countable too
since its boundary is nowhere dense. Take $R=X\setminus\overline W$. $\blacksquare$
