---
value: true
status: lean
lean: TopologyByExample.CompactParacompactProfiles.millerDiamondCompact_paracompactSpace
lean_proof: TopologyByExample.CompactParacompactProfiles.millerDiamondCompact_paracompactSpace required_pos_diamond
---
## Proof

We show that $X = M^{\circ} \sqcup D$ is regular and Lindelöf, and conclude by the theorem that [regular Lindelöf spaces are paracompact](../../theorems/regular-lindelof-implies-paracompact.md).

*Regular.* Because $X$ is [Hausdorff](t2.md), it is [T₁](../../theorems/t2-implies-t1.md) and hence [R₀](../../theorems/t1-implies-r0.md). Because $X$ is [completely normal](completely-normal.md), it is [normal](../../theorems/completely-normal-implies-normal.md). Hence $X$ is [completely regular](../../theorems/normal-r0-implies-completely-regular.md) and therefore [regular](../../theorems/completely-regular-implies-regular.md).

*Lindelöf.* As a subspace of the Euclidean plane $\mathbb{R}^2$, $M^{\circ}$ is second countable and hence [Lindelöf](../../theorems/second-countable-implies-lindelof.md). The one-point compactification $D$ is compact, hence [$\sigma$-compact](../../theorems/compact-implies-sigma-compact.md) and therefore [Lindelöf](../../theorems/sigma-compact-implies-lindelof.md). Given any open cover $\mathcal{U}$ of $X$, the traces $\{U \cap M^{\circ} : U \in \mathcal{U}\}$ and $\{U \cap D : U \in \mathcal{U}\}$ admit countable subcovers of $M^{\circ}$ and $D$ respectively, and the union of the corresponding members of $\mathcal{U}$ is a countable subcover of $X$. Thus $X$ is Lindelöf.

Therefore $X$ is paracompact. $\blacksquare$
