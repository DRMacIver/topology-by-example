---
value: true
status: lean
lean: TopologyByExample.CompactParacompactProfiles.millerArensFort_paracompactSpace
lean_proof: TopologyByExample.CompactParacompactProfiles.millerArensFort_paracompactSpace required_pos_ch
---
## Proof

We show that $X = M^{\circ} \sqcup D$ is Lindelöf and countably paracompact, and conclude by the theorem that [countably paracompact Lindelöf spaces are paracompact](../../theorems/lindelof-countably-paracompact-implies-paracompact.md).

*Lindelöf.* As a subspace of the Euclidean plane $\mathbb{R}^2$, $M^{\circ}$ is second countable and hence [Lindelöf](../../theorems/second-countable-implies-lindelof.md). The [Arens–Fort space](../arens-fort-space/index.md) $D$ is countable and hence [Lindelöf](../../theorems/countable-implies-lindelof.md). Given any open cover $\mathcal{U}$ of $X$, the traces $\{U \cap M^{\circ} : U \in \mathcal{U}\}$ and $\{U \cap D : U \in \mathcal{U}\}$ admit countable subcovers of $M^{\circ}$ and $D$ respectively, and the union of the corresponding members of $\mathcal{U}$ is a countable subcover of $X$. Thus $X$ is Lindelöf.

*Countably paracompact.* Because $X$ is [perfectly normal](perfectly-normal.md) and [perfectly normal spaces are countably paracompact](../../theorems/perfectly-normal-implies-countably-paracompact.md), $X$ is countably paracompact.

Therefore $X$ is paracompact. $\blacksquare$
