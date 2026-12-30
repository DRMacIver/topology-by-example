---
name: 'Arbitrary powers satisfy the countable chain condition and are strongly Choquet'
order: 6
status: lean
lean: TopologyByExample.MeasureInterval.example_powers
---
## Statement

For every index set $I$, the power $X^I$ satisfies the
[countable chain condition](../../../properties/countable-chain-condition.md)
and is [strongly Choquet](../../../properties/strongly-choquet.md).

## Proof

Every finite power satisfies the
[chain condition for measure refinements](../../../theorems/measure-traces-chain-condition.md).
The [finite subproduct theorem](../../../theorems/cellularity-from-finite-subproducts.md)
then gives the chain condition in $X^I$.

The space $X$ is [strongly Choquet](../strongly-choquet.md), and
this passes to [arbitrary products](../../../theorems/arbitrary-products-strongly-choquet.md). $\blacksquare$
