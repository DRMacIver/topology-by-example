---
value: true
status: lean
lean: instance
---
Give the underlying set of $Y$ the topology induced by $c$ from [Cantor space](../cantor-set/index.md). It is metrizable since $c$ is injective and [a countable power of a metrizable space is metrizable](../../theorems/countable-power-metrizable.md). A neighbourhood of $\alpha$ in this topology contains the preimage of a cylinder fixing the first $m$ bits of $c(\alpha)$ for some $m$. It therefore contains $B_R(\alpha,m)$, proving that this topology is coarser than the topology of $Y$. $\blacksquare$

Consequently $Y$ is [functionally Hausdorff](../../theorems/submetrizable-implies-functionally-hausdorff.md) and has a [$G_\delta$-diagonal](../../theorems/submetrizable-implies-gdelta-diagonal.md).
