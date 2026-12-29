---
name: Local separability from Lindelöf neighbourhoods and a σ-locally finite $\pi$-base
kind: implication
hypotheses: [locally-lindelof, sigma-locally-finite-pi-base]
conclusion: locally-separable
status: lean
lean: TopologyByExample.SigmaLocallyFinitePiBase.locallySeparable_of_locallyLindelof
---
## Statement

A [locally Lindelöf](../properties/locally-lindelof.md) space with a
[σ-locally finite $\pi$-base](../properties/sigma-locally-finite-pi-base.md)
is [locally separable](../properties/locally-separable.md).

## Proof

Let $S$ be a Lindelöf neighbourhood of $x$. For each locally finite
layer, cover $S$ by open sets meeting only finitely many members
of that layer. A countable subcover shows that only countably many
members of the layer meet $S$.

It follows that the members of the $\pi$-base contained in
$\operatorname{int} S$ form a countable family. They are a $\pi$-base
there, since every relatively open subset of $\operatorname{int} S$
is open in the ambient space. Choosing a point from each gives a countable
dense subset of this open neighbourhood of $x$. $\blacksquare$
