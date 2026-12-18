---
name: Meta-Lindelöf countably metacompact T₀ C-spaces are D-spaces
kind: implication
hypotheses: [t0, meta-lindelof, countably-metacompact, c-space]
conclusion: van-douwen-d-space
status: lean
lean: TopologyByExample.VanDouwenDSpace.of_cSpace_meta_countablyMetacompact
---
## Statement

Every [meta-Lindelöf](../properties/meta-lindelof.md)
[countably metacompact](../properties/countably-metacompact.md)
[T₀](../properties/t0.md) [$C$-space](../properties/c-space.md)
is a [D-space](../properties/van-douwen-d-space.md) in the sense of van Douwen.

## Proof

Let $Z$ be the subspace of closed points. For $x\in Z$, choose $y$
with $x\in\operatorname{int}(\uparrow y)$. Then
$y\in\overline{\{x\}}=\{x\}$, so $y=x$. The same argument shows that
$\operatorname{int}(\uparrow x)$ contains no other closed point.
Hence $Z$ is discrete and is a D-space by taking the entire space as
the kernel.

In a meta-Lindelöf countably metacompact T₀ space every point
[has a closed specialisation](t0-meta-lindelof-countably-metacompact-nonempty-implies-has-closed-point.md).
Thus a closed discrete kernel in $Z$ for the restricted neighbourhood
assignment [remains closed discrete and covers the whole space by its
assigned sets](menger-closed-specializations.md). $\blacksquare$
