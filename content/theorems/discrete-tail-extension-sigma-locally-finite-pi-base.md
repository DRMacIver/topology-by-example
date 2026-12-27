---
name: 'A σ-locally finite $\pi$-base for a discrete tail extension'
kind: transfer
operator: discrete-tail-extension
clauses:
  - [result.sigma-locally-finite-pi-base]
status: lean
lean: TopologyByExample.DiscreteTailExtension.sigmaLocallyFinitePiBase
---
## Statement

Every [discrete tail extension](../operators/discrete-tail-extension.md)
has a [σ-locally finite $\pi$-base](../properties/sigma-locally-finite-pi-base.md).

## Proof

The [leaves are dense](discrete-tail-extension-dense-isolated-points.md),
so their singletons form a $\pi$-base. For fixed $n$, the family
$\{\{d(x,n)\}:x\in X\}$ is locally finite. The open set $T_{n+1}$
misses the entire row and contains every root, while at a leaf an
open singleton meets at most one member. $\blacksquare$
