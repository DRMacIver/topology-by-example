---
name: A disjoint sum is Corson compact iff both summands are
kind: transfer
operator: sum
rule: iff-all
property: corson-compact
axioms: []
status: lean
lean: TopologyByExample.CompactHausdorff.corsonCompactSpace_sum_iff
---
## Statement

$X \sqcup Y$ is [Corson compact](../properties/corson-compact.md) if and only if $X$ and $Y$ are
both Corson compact.

## Proof

If $X \sqcup Y$ is Corson compact, both clopen summands are compact Hausdorff and inherit embeddings
into the same $\Sigma$-product. Conversely, given embeddings $e_X : X \to \Sigma(\mathbb{R}^{\Gamma_X})$
and $e_Y : Y \to \Sigma(\mathbb{R}^{\Gamma_Y})$, placing them on disjoint blocks of
$\Gamma_X \sqcup \Gamma_Y$ with one extra coordinate separating $X$ (value $0$) from $Y$ (value
$1$) produces an embedding of $X \sqcup Y$ into $\Sigma(\mathbb{R}^{1 + \Gamma_X + \Gamma_Y})$.
$\blacksquare$
