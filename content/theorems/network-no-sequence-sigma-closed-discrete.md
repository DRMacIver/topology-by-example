---
name: T₁ spaces with a σ-locally finite network and no injective convergent sequence are σ-closed-discrete
kind: implication
hypotheses: [t1, sigma-locally-finite-network, ~has-nontrivial-convergent-sequence]
conclusion: sigma-closed-discrete
status: lean
lean: TopologyByExample.NodecOrbit.Network.closed_discrete
---
## Statement

Every [$T_1$ space](../properties/t1.md) with a
[σ-locally finite network](../properties/sigma-locally-finite-network.md)
and [no nontrivial convergent sequence](../properties/has-nontrivial-convergent-sequence.md)
is [σ-closed-discrete](../properties/sigma-closed-discrete.md).

## Proof

By the [exceptional point construction](network-injective-sequence-layers.md)
the sets $D_n$ cover the space. Every subset of $D_n$ is closed.
Indeed each point outside the subset has a neighbourhood meeting it
in only finitely many points, which we may remove since singletons
are closed. Thus every $D_n$ is closed discrete. $\blacksquare$
