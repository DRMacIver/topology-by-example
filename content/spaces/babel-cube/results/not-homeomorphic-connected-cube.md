---
name: The Babel cube is not homeomorphic to the connected Babel cube
status: lean
lean: TopologyByExample.BabelCube.not_nonempty_homeomorph_connectedBabelCube
order: 11
---
## Statement

$\mathcal{B}$ is not homeomorphic to the
[connected Babel cube](../../connected-babel-cube/index.md) $\mathcal{C}$.

## Proof

The space $\mathcal{C}$ is [path connected](../../connected-babel-cube/injectively-path-connected.md), hence
connected, while $\mathcal{B}$ is [not connected](../connected.md), and connectedness is preserved
by homeomorphisms. $\blacksquare$

So each of the two spaces is homeomorphic to a subspace of the other
([$\mathcal{C}$ in $\mathcal{B}$](embeds-connected-cube.md),
[$\mathcal{B}$ in $\mathcal{C}$](../../connected-babel-cube/results/embeds-babel-cube.md)), but they
are not homeomorphic.
