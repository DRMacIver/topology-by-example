---
name: "Convergent sequences and the single-point indiscrete blow-up"
kind: transfer
operator: single-point-blowup
rule: iff-all
property: has-nontrivial-convergent-sequence
status: lean
lean: TopologyByExample.IndiscreteProducts.blowOne_convergent
---
## Statement

A space $X$ has a [nontrivial convergent sequence](../properties/has-nontrivial-convergent-sequence.md) if and only if its [single-point indiscrete blow-up](../operators/single-point-blowup.md) $\hat X$ does.

## Proof

If $X$ is empty, so is $\hat X$ and there is nothing to prove, so suppose that $X$ is nonempty. Every open set of $\hat X$ is the preimage of an open set of $X$ under the map $r$ collapsing the added points to the chosen point $b$, and $X$ embeds in $\hat X$. The class of points indistinguishable from $b$ in $\hat X$ has at least two elements. A convergent injective sequence of $X$ is one of $\hat X$. Conversely the fibres of $r$ are finite, so the image under $r$ of an injective sequence takes infinitely many values, and a subsequence with distinct images converges in $X$. $\blacksquare$
