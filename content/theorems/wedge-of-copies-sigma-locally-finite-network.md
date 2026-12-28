---
name: σ-locally finite networks in wedges of copies
kind: transfer
operator: wedge-of-copies
conditions: [arg1.nontrivial, arg2.nonempty]
clauses:
  - [~arg1.t1, ~result.sigma-locally-finite-network, arg1.sigma-locally-finite-network]
  - [~arg1.t1, ~result.sigma-locally-finite-network, arg2.sigma-locally-finite-network]
  - [~arg1.gdelta-points, ~arg1.sigma-locally-finite-network, ~arg2.sigma-locally-finite-network, result.sigma-locally-finite-network]
status: lean
lean: TopologyByExample.WedgeOfCopies.sigmaLocallyFiniteNetwork
lean_proof: >-
  let e := TopologyByExample.WedgeOfCopies.sigmaLocallyFiniteNetwork_factors (Y := X) (M := Y);
  ⟨fun t h ↦ (e t h).1, fun t h ↦ (e t h).2, TopologyByExample.WedgeOfCopies.sigmaLocallyFiniteNetwork⟩
---
## Statement

Let $X$ be [T₁](../properties/t1.md) with at least two points and $L$ be nonempty. If the [wedge of copies](../operators/wedge-of-copies.md) $X\bowtie L$ has a [σ-locally finite network](../properties/sigma-locally-finite-network.md), then so do both factors. The converse holds if $X$ has [Gδ points](../properties/gdelta-points.md).

## Proof

Restrict the network to a copy of $X$ and to a nonvertex fibre.

Conversely, the open complement of the vertex inherits a σ-locally finite network from the [product](product-sigma-locally-finite-network.md) $X\times L$. Write $\{x_0\}=\bigcap_m V_m$ with the $V_m$ open. Intersect each layer of the network with the complement of $\pi^{-1}(V_m)$, using a separate layer for each $m$. The new layers remain locally finite away from the vertex, and each misses a neighbourhood of the vertex. Since every nonvertex point lies outside some $\pi^{-1}(V_m)$, adjoining the singleton vertex as one further network member suffices. $\blacksquare$
