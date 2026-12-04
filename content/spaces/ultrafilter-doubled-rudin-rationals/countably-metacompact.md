---
value: false
status: lean
lean: TopologyByExample.T1NonLocallyConnectedBiconnected.UltrafilterDoubledRudinRationals.not_countablyMetacompactSpace
---
## Proof

The set $D = X \setminus \mathbb{N} = (U \times \{0\}) \sqcup (U \times \{1\})$ is closed in $X$ (since $\mathbb{N}$ is open in $X$). The continuous projection $\pi : D \to U$ sending $(u, i) \mapsto u$ has a continuous section $u \mapsto (u, 0)$, so $U = R \times \mathbb{Q}$ is a continuous retract of $D$. Moreover, [Rudin’s Dowker space](../rudin-dowker-space/index.md) embeds as the closed subspace $R \times \{0\} \subseteq R \times \mathbb{Q}$.

If $X$ were countably metacompact, then $D$ would be countably metacompact (by [countable metacompactness passes to closed subspaces](../../theorems/closed-subspace-countably-metacompact.md)), $U$ would be countably metacompact (by [countable metacompactness passes to retracts](../../theorems/retract-countably-metacompact.md)), and $R$ would be countably metacompact. Since $R$ is [normal](../rudin-dowker-space/normal.md) and [normal countably metacompact spaces are countably paracompact](../../theorems/normal-countably-metacompact-implies-countably-paracompact.md), this contradicts that [Rudin’s Dowker space is not countably paracompact](../rudin-dowker-space/countably-paracompact.md). Hence $X$ is not countably metacompact. $\blacksquare$
