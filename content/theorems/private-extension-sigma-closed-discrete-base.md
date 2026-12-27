---
name: "Recovering closed discrete layers from the $\\pi$-base of a private extension"
kind: transfer
operator: private-extension
clauses:
  - [~arg1.t1, ~result.sigma-locally-finite-pi-base, arg1.sigma-closed-discrete]
status: lean
lean: TopologyByExample.PrivateExtension.sigmaClosedDiscrete_of_piBase
lean_proof: "fun h ↦ @TopologyByExample.PrivateExtension.sigmaClosedDiscrete_of_piBase _ _ h"
---
## Statement

Let $X$ be a [$T_1$ space](../properties/t1.md). If its
[private extension](../operators/private-extension.md) has a
[σ-locally finite $\pi$-base](../properties/sigma-locally-finite-pi-base.md),
then $X$ is [σ-closed-discrete](../properties/sigma-closed-discrete.md).

## Proof

Write the $\pi$-base as $\bigcup_n\mathcal B_n$, with each
$\mathcal B_n$ locally finite. Set $D_n=\{x:\{x_1\}\in\mathcal B_n\}$.
Every leaf singleton must occur in the $\pi$-base, so these sets
cover $X$. An open neighbourhood of $x$ in the extension meeting
only finitely many members of $\mathcal B_n$ restricts to a
neighbourhood meeting only finitely many points of $D_n$,
since it contains the leaves of each point of its trace.
Thus $D_n$ is [closed and discrete](locally-finite-singletons-closed-discrete.md). $\blacksquare$
