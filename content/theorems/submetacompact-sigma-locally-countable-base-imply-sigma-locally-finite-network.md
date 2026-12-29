---
name: A σ-locally finite network from a σ-locally countable base and submetacompactness
kind: implication
hypotheses: [submetacompact, sigma-locally-countable-base]
conclusion: sigma-locally-finite-network
status: lean
lean: TopologyByExample.HasSigmaLocallyCountableBase.network_of_submetacompact
---
## Statement

A [submetacompact](../properties/submetacompact.md) space with a
[σ-locally countable base](../properties/sigma-locally-countable-base.md)
has a [σ-locally finite network](../properties/sigma-locally-finite-network.md).

## Proof

Write the base as the union of countably many locally countable
families $\mathcal B_n$. For each $n$ take a
[σ-locally finite family](submetacompact-locally-countable-family-refinement.md)
refining each $B\in\mathcal B_n$ at all its points.

Given $x\in U$ with $U$ open, choose $B$ in some $\mathcal B_n$ with
$x\in B\subseteq U$. Its refinement supplies a set $L$ with
$x\in L\subseteq B$. Thus the union of the refining families is a
network, and it is still σ-locally finite. $\blacksquare$
