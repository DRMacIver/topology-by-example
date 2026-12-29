---
name: 'Dense isolated points in $T_{1/2}$ almost P-spaces with a σ-locally finite network'
kind: implication
hypotheses: [sigma-locally-finite-network, almost-p-space, t-half]
conclusion: dense-isolated-points
status: lean
lean: TopologyByExample.AlmostPSpace.denseIsolated_of_sigmaNetwork
---
## Statement

A [$T_{1/2}$](../properties/t-half.md)
[almost P-space](../properties/almost-p-space.md) with a
[σ-locally finite network](../properties/sigma-locally-finite-network.md)
has [dense isolated points](../properties/dense-isolated-points.md).

## Proof

Take $x$ in a nonempty open set $U$. The intersection of all open
neighbourhoods of $x$ has
[nonempty interior](almost-p-space-sigma-locally-finite-network-criterion.md)
$V$, contained in $U$. If $V=\{x\}$ then $x$ is isolated. Otherwise
there is some $y\in V$ distinct from $x$. Every neighbourhood of $x$
contains $y$, so $\{y\}$ is not closed. It must be open by $T_{1/2}$.
$\blacksquare$
