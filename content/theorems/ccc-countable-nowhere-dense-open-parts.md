---
name: 'An uncountable ccc space with countable nowhere dense sets has a nonempty open set with no nonempty countable open subset'
kind: general
concerns:
  properties: [countable-chain-condition, countable]
status: lean
lean: TopologyByExample.NodecMartin.uniform
---
## Statement

Let $X$ be an uncountable space satisfying the
[countable chain condition](../properties/countable-chain-condition.md), and suppose all
[nowhere dense](../glossary/meagre-and-nowhere-dense.md) subsets of $X$ are
[countable](../properties/countable.md). Then there is a nonempty open
set $R$ all of whose nonempty open subsets are uncountable.

## Proof

Let $U$ be the union of all countable open sets. This
[open subspace has the countable chain condition](open-subspace-countable-chain-condition.md),
so it is [weakly Lindelöf](countable-chain-condition-implies-weakly-lindelof.md).
Hence some countable subfamily has union $W$ dense in $U$. Now
$W$ is countable and open, so $\overline W$ is countable too
since its boundary is nowhere dense. Take $R=X\setminus\overline W$,
which is nonempty because $X$ is uncountable. A countable open subset
of $R$ lies in $U\subseteq\overline W$, so it is empty. $\blacksquare$
