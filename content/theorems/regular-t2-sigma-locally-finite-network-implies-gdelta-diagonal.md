---
name: 'A regular Hausdorff space with a $\sigma$-locally finite network has a $G_\delta$ diagonal'
kind: implication
hypotheses: [regular, t2, sigma-locally-finite-network]
conclusion: gdelta-diagonal
status: lean
lean: TopologyByExample.NetworkPairs.diagonal
---
## Statement

A regular Hausdorff space with a $\sigma$-locally finite network has a $G_\delta$ diagonal.

## Proof

The square is regular and [has a $\sigma$-locally finite network](product-sigma-locally-finite-network.md).
Thus [each closed subset of the square is a $G_\delta$](regular-sigma-locally-finite-network-implies-gdelta-space.md).
The diagonal is closed by Hausdorffness. $\blacksquare$
