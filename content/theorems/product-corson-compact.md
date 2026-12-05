---
name: A product of two nonempty spaces is Corson compact iff both factors are
kind: transfer
operator: product
rule: iff-all
property: corson-compact
conditions: [arg1.nonempty, arg2.nonempty]
forward_lean: TopologyByExample.CompactHausdorff.corsonCompactSpace_prod
axioms: []
status: lean
lean: TopologyByExample.CompactHausdorff.corsonCompactSpace_prod_iff
---
## Statement

The product of two [Corson compact](../properties/corson-compact.md) spaces is Corson compact; when
both factors are nonempty, the converse also holds.

## Proof

Pairing embeddings $e_X : X \to \Sigma(\mathbb{R}^{\Gamma_X})$ and
$e_Y : Y \to \Sigma(\mathbb{R}^{\Gamma_Y})$ on $\Gamma_X \sqcup \Gamma_Y$ embeds $X \times Y$ into
$\Sigma(\mathbb{R}^{\Gamma_X \sqcup \Gamma_Y})$. Conversely, when both factors are nonempty, each
factor embeds into $X \times Y$ and is compact Hausdorff, hence Corson compact. $\blacksquare$
