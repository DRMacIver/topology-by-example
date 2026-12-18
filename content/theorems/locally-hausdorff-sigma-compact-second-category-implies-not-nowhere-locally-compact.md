---
name: Compact neighbourhoods in locally Hausdorff σ-compact spaces of second category
kind: implication
hypotheses: [locally-hausdorff, sigma-compact, second-category]
conclusion: ~nowhere-locally-compact
status: lean
lean: TopologyByExample.LocallyHausdorffSpace.not_nowhere_of_sigmaCompact
---
## Statement

A [locally Hausdorff](../properties/locally-hausdorff.md)
[σ-compact](../properties/sigma-compact.md) space of
[second category](../properties/second-category.md) cannot be
[nowhere locally compact](../properties/nowhere-locally-compact.md).

## Proof

Some compact set $K$ in a countable compact cover has closure with
nonempty interior. Choose a nonempty open Hausdorff set
$H\subseteq\operatorname{int}\overline K$. Then $K\cap H$ is dense in $H$.

The subspace $K$ inherits local Hausdorffness from $X$ and is
[paracompact by compactness](compact-implies-paracompact.md).
By the [neighbourhood shrinking argument for paracompact locally Hausdorff spaces](locally-hausdorff-paracompact-sigma-relatively-compact-second-category-implies-not-nowhere-locally-compact.md),
there is a nonempty relatively open set $V$ in $K$ whose closure in $K$
is contained in $K\cap H$. Write $V=K\cap U$ for an open $U\subseteq H$.

The closure of $V$ in $K$ is compact, hence closed in the Hausdorff
space $H$. Since $V$ is dense in $U$, this closure contains $U$.
Thus $K$ has nonempty interior. $\blacksquare$
