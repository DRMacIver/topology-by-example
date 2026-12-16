---
name: The components are copies of the connected cube
status: lean
lean: TopologyByExample.BabelCube.nonempty_homeomorph_connectedComponent
order: 7
---
## Statement

Every connected component of $\mathcal{B}$ is homeomorphic to the
[connected Babel cube](../../connected-babel-cube/index.md) $\mathcal{C}$.

## Proof

Fix a homeomorphism $\varphi : \mathcal{B} \to K \times \mathcal{C}$ with $K = 2^{\mathbb{N}}$, as
given by the [decomposition](cantor-decomposition.md). Since $\mathcal{C}$ is
[path connected](../../connected-babel-cube/injectively-path-connected.md), hence connected, every slice $\{k\} \times \mathcal{C}$ is
connected. Conversely the first projection carries a connected set to a connected subset of the
totally disconnected space $K$, a single point. So the components of $K \times \mathcal{C}$ are
exactly the slices $\{k\} \times \mathcal{C}$, each homeomorphic to $\mathcal{C}$, and $\varphi$
carries the components of $\mathcal{B}$ onto them. $\blacksquare$
