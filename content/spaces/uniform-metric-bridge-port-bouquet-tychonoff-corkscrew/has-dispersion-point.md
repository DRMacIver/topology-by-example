---
value: false
status: lean
lean: TopologyByExample.LiphamUniformPort.UniformPortCorkscrew.not_hasDispersionPoint
---
## Proof

Let $x\in X$ and fix $b\in B$. At most one point of $Y$ is sent to $x$ by $c_b$, and the bridge tree [has no dispersion point](../uniform-metric-bridge-tree/has-dispersion-point.md). So $Y$, with that point removed if there is one, contains a connected set with at least two points, and its image under the embedding $c_b$ is such a set in $X\setminus\{x\}$. Hence no point of $X$ is a dispersion point. $\blacksquare$
