---
name: 'A criterion for metrizability'
order: 10
status: lean
lean: TopologyByExample.BranchBox.metric_iff
---
## Statement

The space $X_A$ is metrizable if and only if $A$ is countable.

## Proof

*Countably many tests suffice.* They give
[complete metrizability](../values/completely-metrizable.md).

*Metrizability forces countability.* A metrizable space is first
countable, so the [character calculation](characters.md) gives
$|A|\le\aleph_0$. $\blacksquare$
