---
value: false
status: lean
lean: TopologyByExample.T1NonLocallyConnectedBiconnected.UltrafilterDoubledRudinRationals.not_locallyConnectedSpace
---
## Proof

Because [Rudin’s Dowker space](../rudin-dowker-space/index.md) is a $P$-space (hence totally separated and totally disconnected) and [the rationals](../rationals/index.md) are totally disconnected with no isolated points, their product $U = R \times \mathbb{Q}$ is totally disconnected and has no isolated points. Since $U \times \{0\}$ is a nonempty open subspace of $X$ homeomorphic to $U$, any connected open neighbourhood of a point $(u_0, 0)$ contained in $U \times \{0\}$ would be a singleton, contradicting that $U$ has no isolated points. Hence $X$ is not locally connected. $\blacksquare$
