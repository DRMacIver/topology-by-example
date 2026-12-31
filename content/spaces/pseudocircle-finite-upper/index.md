---
name: The pseudocircle times the finite upper hyperspace of a discrete continuum
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: "TopologyByExample.Pseudocircle × TopologyByExample.FiniteUpper (WithDiscreteTopology ℝ)"
  module: TopologyByExample.Spaces.PseudocircleFiniteUpper
forms:
  subject: the pseudocircle times the finite upper hyperspace of a discrete continuum
---
## Definition

Let $P$ be the [pseudocircle](../pseudocircle/index.md) and let
$D$ be the [discrete real line](../discrete-reals/index.md).
Form the product $P\times H(D)$, where $H(D)$ is the
[nonempty finite upper Vietoris hyperspace](../../operators/finite-upper.md)
of $D$. Its points are the nonempty finite subsets of $D$.
The least open neighbourhood of $A\in H(D)$ consists of all
nonempty subsets of $A$.

## Description

The product is [locally finite](locally-finite.md). Every nonempty
closed set is uncountable, so the space is
[pseudonormal](pseudonormal.md). Projection onto the pseudocircle
gives an [infinite fundamental group](finite-fundamental-group.md).
