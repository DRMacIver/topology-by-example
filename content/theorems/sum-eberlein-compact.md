---
name: A disjoint sum is Eberlein compact iff both summands are
kind: transfer
operator: sum
rule: iff-all
property: eberlein-compact
axioms: []
status: lean
lean: TopologyByExample.CompactHausdorff.eberleinCompactSpace_sum_iff
---
## Statement

$X \sqcup Y$ is [Eberlein compact](../properties/eberlein-compact.md) if and only if $X$ and $Y$
are both Eberlein compact.

## Proof

If $X \sqcup Y$ is Eberlein compact, both summands are closed subspaces of $X \sqcup Y$ and hence
Eberlein compact. Conversely, given embeddings $e_X : X \to c_0(\Gamma_X)$ and
$e_Y : Y \to c_0(\Gamma_Y)$, placing them on disjoint blocks of $\Gamma_X \sqcup \Gamma_Y$ and
adding one extra coordinate equal to $0$ on $X$ and $1$ on $Y$ yields a continuous injection from
compact $X \sqcup Y$ into Hausdorff $c_0(1 + \Gamma_X + \Gamma_Y)$, hence an embedding.
$\blacksquare$
