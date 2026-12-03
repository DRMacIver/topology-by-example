---
value: false
status: lean
lean: TopologyByExample.AttachedDispersionFan.not_weaklyLocallyCompactSpace
---
Suppose for contradiction that $A$ is weakly locally compact. Then its closed subspace $K_0 \cong K$ is also weakly locally compact: for any $x \in K_0$, intersecting a compact neighbourhood of $x$ in $A$ with the closed set $K_0$ gives a compact neighbourhood of $x$ in $K_0$. Because $K$ is [second countable](../knaster-kuratowski-fan/second-countable.md), it is Lindelöf (since [second countable spaces are Lindelöf](../../theorems/second-countable-implies-lindelof.md)), and every [Lindelöf weakly locally compact space is σ-compact](../../theorems/lindelof-weakly-locally-compact-implies-sigma-compact.md). This contradicts that $K$ is [not σ-compact](../knaster-kuratowski-fan/sigma-compact.md). $\blacksquare$
