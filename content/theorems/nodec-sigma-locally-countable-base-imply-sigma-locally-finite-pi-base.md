---
name: A σ-locally finite $\pi$-base in nodec spaces with locally countable layers
kind: implication
hypotheses: [sigma-locally-countable-base, nodec]
conclusion: sigma-locally-finite-pi-base
status: lean
lean: TopologyByExample.HasSigmaLocallyCountableBase.piBase_of_nodec
---
## Statement

Every [nodec space](../properties/nodec.md) with a
[σ-locally countable base](../properties/sigma-locally-countable-base.md)
has a [σ-locally finite $\pi$-base](../properties/sigma-locally-finite-pi-base.md).

## Proof

The base is [point-countable](sigma-locally-countable-base-implies-point-countable-base.md),
so the space is [first countable](point-countable-base-implies-first-countable.md).
It is therefore a [$k_1$-space](../properties/k1-space.md), since any
failure of closedness is witnessed on a compact set consisting of a
convergent sequence and its limit.

Given a nonempty open set $U$, choose a
[hyperconnected open set](nodec-k1-hyperconnected-open-family.md)
$W$ meeting $U$. Fix a point of $W$. For each locally countable
layer of the base choose an open neighbourhood of this point in $W$
meeting only countably many members of that layer. Every member of the
layer meeting $W$ must meet this neighbourhood by hyperconnectedness.
Thus $U\cap W$ meets only countably many members of the whole base,
giving the [criterion for a σ-locally finite $\pi$-base](sigma-locally-countable-base-pi-base-criterion.md).
$\blacksquare$
