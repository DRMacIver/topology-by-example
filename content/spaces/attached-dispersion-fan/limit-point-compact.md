---
value: false
status: lean
lean: TopologyByExample.AttachedDispersionFan.not_limitPointCompact
---
Suppose for contradiction that $A$ is limit point compact. Then its closed subspace $K_0 \cong K$ is also limit point compact: any infinite subset of $K_0$ has a limit point in $A$, which lies in $K_0$ because $K_0$ is closed. Since $K$ is [metrizable](../knaster-kuratowski-fan/metrizable.md), it is T₁, so $K$ would be [countably compact](../../theorems/t1-limit-point-compact-implies-countably-compact.md). Because $K$ is [second countable](../knaster-kuratowski-fan/second-countable.md), it is Lindelöf (since [second countable spaces are Lindelöf](../../theorems/second-countable-implies-lindelof.md)), so countable compactness would make $K$ [compact](../../theorems/lindelof-countably-compact-implies-compact.md) and hence [σ-compact](../../theorems/compact-implies-sigma-compact.md), contradicting that $K$ is [not σ-compact](../knaster-kuratowski-fan/sigma-compact.md). $\blacksquare$
