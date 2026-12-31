---
name: 'Lower-set space on $\omega^*+\omega_1$ plus the rationals'
construction:
  operator: sum
  args: [lower-reverse-omega-omega-one, rationals]
forms:
  subject: 'the sum of the lower-set space on $\omega^*+\omega_1$ and the rationals'
---
## Definition

Take the [topological sum](../../operators/sum.md) of the
[lower-set space on $\omega^*+\omega_1$](../lower-reverse-omega-omega-one/index.md)
and the [rationals](../rationals/index.md).

## Description

The first summand makes this space
[uncountable](../lower-reverse-omega-omega-one/countable.md). Both summands
are separable, [locally countable](../../theorems/sum-locally-countable.md)
and [meagre in themselves](../../theorems/sum-second-category.md), so
the same is true of the sum. In particular it has the
[countable chain condition](../../theorems/sum-countable-chain-condition.md).

The first summand is
[hereditarily connected](../lower-reverse-omega-omega-one/hereditarily-connected.md)
and therefore
[hereditarily collectionwise normal](../../theorems/hereditarily-connected-implies-hereditarily-collectionwise-normal.md).
The second summand is metrizable. Hence the
[sum is hereditarily collectionwise normal](../../theorems/sum-hereditarily-collectionwise-normal.md).
It [fails weak local compactness](../../theorems/sum-weakly-locally-compact.md)
because [the rationals do](../rationals/weakly-locally-compact.md).
