---
value: false
status: lean
lean: TopologyByExample.S2MillerRefinements.MillerTodorcevicStrongS.not_paracompactSpace
lean_proof: TopologyByExample.S2MillerRefinements.MillerTodorcevicStrongS.not_paracompactSpace required_pos_ch
---
## Proof

The remainder $D$ embeds as a closed subspace of $X$. If $X$ were paracompact, then $D$ would be
paracompact because
[closed subspaces of paracompact spaces are paracompact](../../theorems/closed-subspace-paracompact.md).
Since [Todorčević’s strong S-space is perfectly normal](../todorcevic-strong-s-space/perfectly-normal.md)
and hence normal, $D$ would then be fully T₄ (by
[normal paracompact spaces are fully T₄](../../theorems/normal-paracompact-implies-fully-t4.md)),
contradicting that [Todorčević’s strong S-space is not fully T₄](../todorcevic-strong-s-space/fully-t4.md).
$\blacksquare$
