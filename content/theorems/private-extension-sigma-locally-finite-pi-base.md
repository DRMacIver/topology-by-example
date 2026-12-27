---
name: "A σ-locally finite $\\pi$-base for a private extension"
kind: transfer
operator: private-extension
clauses:
  - [~arg1.sigma-closed-discrete, result.sigma-locally-finite-pi-base]
status: lean
lean: TopologyByExample.PrivateExtension.sigmaLocallyFinitePiBase
lean_proof: "fun h ↦ @TopologyByExample.PrivateExtension.sigmaLocallyFinitePiBase _ _ h"
---
## Statement

If $X$ is [σ-closed-discrete](../properties/sigma-closed-discrete.md),
its [private extension](../operators/private-extension.md) has a
[σ-locally finite $\pi$-base](../properties/sigma-locally-finite-pi-base.md).

## Proof

The leaf singletons form a $\pi$-base since each nonempty open set
contains a leaf. Group them according to a countable cover of $X$
by closed discrete sets. For any such set $D$, each point of $X$
has a neighbourhood meeting $D$ in at most one point. The inverse
image under the projection to $X$ then meets at most two of the
leaf singletons over $D$. $\blacksquare$
