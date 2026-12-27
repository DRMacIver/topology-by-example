---
name: 'The Baire property in the α-topology'
kind: transfer
operator: nowhere-dense-refinement
rule: iff-all
property: baire
status: lean
lean: TopologyByExample.NowhereDenseRefinement.baire_iff
---
## Statement

The [nowhere dense refinement](../operators/nowhere-dense-refinement.md)
$X^\alpha$ is [Baire](../properties/baire.md) if and only if $X$ is.

## Proof

A space is Baire exactly when every meagre set has empty interior.
The [meagre sets](nowhere-dense-refinement-meagre.md) are unchanged,
and a set has nonempty interior in $X$ if and only if it does in
$X^\alpha$. Indeed each nonempty refined open set contains a nonempty
original open set, and the original open sets remain open. $\blacksquare$
