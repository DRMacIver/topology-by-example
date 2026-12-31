---
name: Lower-set successor of the continuum plus the rationals
construction:
  operator: sum
  args: [lower-set-supercontinuum-ordinal, rationals]
forms:
  subject: the sum of the lower-set successor of the continuum and the rationals
---
## Definition

Take the [topological sum](../../operators/sum.md) of the
[initial ordinal $\mathfrak c^+$ with its lower-set topology](../lower-set-supercontinuum-ordinal/index.md)
and the [rational numbers](../rationals/index.md).

## Description

This space has a [countable $\pi$-base](../../theorems/sum-countable-pi-weight.md)
despite its [cardinality above the continuum](../../theorems/sum-cardinality-at-most-c.md),
which comes from the $\mathfrak c^+$ points of the first summand.
In that summand every nonempty open set contains the open
singleton $\{0\}$. In the second, take an ordinary countable base.

The first summand is [hereditarily connected](../lower-set-supercontinuum-ordinal/hereditarily-connected.md),
so it is [hereditarily collectionwise normal](../../theorems/hereditarily-connected-implies-hereditarily-collectionwise-normal.md).
The rational summand is metrizable and the property
[passes to the sum](../../theorems/sum-hereditarily-collectionwise-normal.md).

The first summand is separable and [fails to be Lindelöf](../lower-set-supercontinuum-ordinal/lindelof.md),
so it [fails to be meta-Lindelöf](../../theorems/meta-lindelof-separable-implies-lindelof.md).
This [rules out para-Lindelöfness](../../theorems/para-lindelof-implies-meta-lindelof.md)
there and [in the sum](../../theorems/sum-para-lindelof.md).
The rational summand supplies singleton path components which
[are not open](../../theorems/sum-open-path-components.md).
