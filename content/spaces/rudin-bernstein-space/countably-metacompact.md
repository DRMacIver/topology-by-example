---
value: false
status: lean
lean: TopologyByExample.RudinBernsteinSpace.not_countablyMetacompactSpace
---
## Proof

[Rudin’s Dowker space](../rudin-dowker-space/index.md) is [normal](../rudin-dowker-space/normal.md)
and [not countably paracompact](../rudin-dowker-space/countably-paracompact.md), so it is not
countably metacompact by the theorem that
[normal countably metacompact spaces are countably paracompact](../../theorems/normal-countably-metacompact-implies-countably-paracompact.md).
Because $v : X \to B(X)$ embeds $X$ as a closed subspace of $B(X)$ and
[countable metacompactness passes to closed subspaces](../../theorems/closed-subspace-countably-metacompact.md),
$B(X)$ is not countably metacompact. $\blacksquare$
