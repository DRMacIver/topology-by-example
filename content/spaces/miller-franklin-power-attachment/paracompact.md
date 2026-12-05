---
value: false
status: lean
lean: TopologyByExample.CompactParacompactProfiles.millerFranklinPower_not_paracompactSpace
lean_proof: TopologyByExample.CompactParacompactProfiles.millerFranklinPower_not_paracompactSpace required_pos_ch
---
## Proof

The space $D$, the [countable power of the Franklin–Rajagopalan space](../franklin-rajagopalan-power/index.md), embeds as a closed subspace of $X$. Because the [Franklin–Rajagopalan space](../franklin-rajagopalan-space/index.md) is [sequentially compact](../franklin-rajagopalan-space/sequentially-compact.md) and [countable powers of sequentially compact spaces are sequentially compact](../../theorems/countable-power-sequentially-compact.md), $D$ is sequentially compact and therefore [countably compact](../../theorems/sequentially-compact-implies-countably-compact.md). On the other hand, the Franklin–Rajagopalan space is [not compact](../franklin-rajagopalan-space/compact.md), so its countable power $D$ is not compact (since [countable powers of compact spaces are compact iff the factor is compact](../../theorems/countable-power-compact.md)).

By the theorem that [countably compact paracompact spaces are compact](../../theorems/paracompact-countably-compact-implies-compact.md), $D$ is not paracompact. Since [closed subspaces of paracompact spaces are paracompact](../../theorems/closed-subspace-paracompact.md), $X$ is not paracompact. $\blacksquare$
