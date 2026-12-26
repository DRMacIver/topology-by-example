---
name: 'σ-locally finite $\pi$-bases in the α-topology'
kind: transfer
operator: nowhere-dense-refinement
rule: iff-all
property: sigma-locally-finite-pi-base
status: lean
lean: TopologyByExample.NowhereDenseRefinement.sigmaLocallyFinitePiBase_iff
---
## Statement

The [nowhere dense refinement](../operators/nowhere-dense-refinement.md)
$X^\alpha$ has a [σ-locally finite $\pi$-base](../properties/sigma-locally-finite-pi-base.md)
if and only if $X$ does.

## Proof

Any original $\pi$-base still works, since each nonempty refined open
set contains a nonempty original open set. A locally finite family
remains locally finite under refinement.

Conversely, take original interiors of the sets in a refined
$\pi$-base. Each such interior is nonempty and these sets refine every
nonempty original open set from inside. Taking original interiors
[preserves local finiteness](nowhere-dense-refinement-local-finiteness.md)
of each of the countably many families. $\blacksquare$
