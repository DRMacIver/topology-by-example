---
name: 'Fréchet–Urysohn one-point compactifications of W-spaces in which countable sets have Lindelöf closure'
kind: general
concerns:
  properties: [w-space, collectionwise-hausdorff, has-closed-point, lindelof, countable-tightness, frechet-urysohn]
  operators: [one-point-compactification]
status: lean
lean: TopologyByExample.WSpace.frechet_support
---
## Statement

Let $X$ be a [collectionwise Hausdorff](../properties/collectionwise-hausdorff.md)
[$W$-space](../properties/w-space.md). Suppose every point specialises
to a [closed point](../properties/has-closed-point.md) and every
countable subset has [Lindelöf closure](../properties/lindelof.md).
If the [one-point compactification](../operators/one-point-compactification.md)
$X^*$ has [countable tightness](../properties/countable-tightness.md),
then $X^*$ is [Fréchet–Urysohn](../properties/frechet-urysohn.md).

## Proof

At ordinary points use the [Fréchet–Urysohn property of $X$](w-space-implies-frechet-urysohn.md).
At $\infty$ countable tightness reduces the problem to finding a
sequence in a countable set $S$ with $\infty\in\overline S$.

Let $Y=\overline{S\cap X}$ in $X$. This Lindelöf closed subspace
is collectionwise Hausdorff since any closed discrete subset of $Y$
is closed discrete in $X$. It inherits the neighbourhood strategy
and contains the closed specialisations of its points. Thus $Y$ is
[paracompact](w-space-collectionwise-hausdorff-paracompact-test.md),
since it is [almost Lindelöf](lindelof-implies-almost-lindelof.md).

The [natural map](one-point-collectionwise-d-space-separable-support.md)
$Y^*\to X^*$ fixing $\infty$ is an embedding whose image contains $S$.
In $Y$ every closed countably compact subspace is Lindelöf and hence
compact. The [selection test at infinity](one-point-closed-countably-compact-escape.md)
therefore gives the desired sequence in $Y^*$, and the embedding
carries it to one in $X^*$. $\blacksquare$
