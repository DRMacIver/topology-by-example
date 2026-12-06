---
name: A product of two nonempty spaces is Eberlein compact iff both factors are
kind: transfer
operator: product
rule: iff-all
property: eberlein-compact
conditions: [arg1.nonempty, arg2.nonempty]
forward_lean: TopologyByExample.CompactHausdorff.eberleinCompactSpace_prod
axioms: []
status: lean
lean: TopologyByExample.CompactHausdorff.eberleinCompactSpace_prod_iff
---
## Statement

The product of two [Eberlein compact](../properties/eberlein-compact.md) spaces is Eberlein
compact; when both factors are nonempty, the converse also holds.

## Proof

Given embeddings $e_X : X \to c_0(\Gamma_X)$ and $e_Y : Y \to c_0(\Gamma_Y)$, pairing them on
$\Gamma_X \sqcup \Gamma_Y$ gives an embedding $X \times Y \to c_0(\Gamma_X \sqcup \Gamma_Y)$.
Conversely, when both factors are nonempty, each factor embeds into $X \times Y$ and is a
continuous image of the compact space $X \times Y$, hence is Eberlein compact. $\blacksquare$
