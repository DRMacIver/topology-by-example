---
name: 'Isolated points in $T_{1/2}$ almost P-spaces with a σ-locally finite $\pi$-base'
kind: implication
hypotheses: [t-half, almost-p-space, sigma-locally-finite-pi-base]
conclusion: dense-isolated-points
status: lean
lean: TopologyByExample.AlmostPSpace.denseIsolated_of_piBase
---
## Statement

A [$T_{1/2}$](../properties/t-half.md) [almost P-space](../properties/almost-p-space.md)
with a [σ-locally finite $\pi$-base](../properties/sigma-locally-finite-pi-base.md)
has a [dense set of isolated points](../properties/dense-isolated-points.md).

## Proof

Given a nonempty open set $U$, take $x\in U$. The
[saturation test](almost-p-space-sigma-locally-finite-pi-base-criterion.md)
gives a nonempty open set $V\subseteq{\uparrow x}\subseteq U$.
If $V=\{x\}$ we are done. Otherwise take $y\in V$ distinct from
$x$. Since $x\in\overline{\{y\}}$, the singleton $\{y\}$ is not closed.
It must therefore be open. $\blacksquare$
