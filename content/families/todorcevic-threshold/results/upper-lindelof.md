---
name: 'The next power fails the Lindelöf property'
order: 8
status: lean
lean: TopologyByExample.TodorcevicPairs.Threshold.not_lindelof_power
---
## Statement

For $n\geq0$ the power $X_n^{n+1}$ is not [Lindelöf](../../../properties/lindelof.md).

## Proof

Otherwise the [closed subspace $D_n$](diagonal-closed.md) would be Lindelöf. Its singletons are [relatively open](diagonal-discrete.md), and no countable collection of them covers it because $|D_n|=\mathfrak b$ by the [cardinality computation](diagonal-size.md) and $\mathfrak b$ is [uncountable](../../../theorems/bounding-number-bounds.md). $\blacksquare$
