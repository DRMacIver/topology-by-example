---
name: A σ-compact factor and three projective covering properties
kind: transfer
operator: product
clauses:
  - [~arg1.projectively-sigma-compact, ~arg2.sigma-compact, result.projectively-sigma-compact]
  - [~arg1.projectively-menger, ~arg2.sigma-compact, result.projectively-menger]
  - [~arg1.projectively-hurewicz, ~arg2.sigma-compact, result.projectively-hurewicz]
exchange: true
lean_proof: >-
  ⟨fun h k ↦ letI := k; TopologyByExample.ProjectivelySigmaCompact.prod_sigmaCompact h,
  fun h k ↦ letI := k; TopologyByExample.ProjectivelyMenger.prod_sigmaCompact h,
  fun h k ↦ letI := k; TopologyByExample.ProjectivelyHurewicz.prod_sigmaCompact h⟩
status: lean
lean: TopologyByExample.Projectively.CountablyAdditive.prod_sigmaCompact
---
## Statement

If $Y$ is [σ-compact](../properties/sigma-compact.md), each of the
properties [projectively σ-compact](../properties/projectively-sigma-compact.md),
[projectively Menger](../properties/projectively-menger.md) and [projectively Hurewicz](../properties/projectively-hurewicz.md)
passes from $X$ to $X\times Y$. The same holds with the factors exchanged.

## Proof

First suppose $Y$ compact. Let $f:X\times Y\to Z$ be continuous and onto
a separable metrizable space. The Vietoris hyperspace $\mathcal K(Z)$ is
again separable metrizable. Indeed, finite lists of members of a countable
base of $Z$ give a countable base of the hyperspace, requiring a compact
set to lie in the union and meet each listed set. Equivalently one can
metrize this topology on nonempty compact sets by the Hausdorff metric
and take the empty set isolated.

The [map of sections](vietoris-continuous-sections.md)
$x\mapsto f[\{x\}\times Y]$ is continuous. Its image $\mathcal A$ in
the hyperspace has the required covering property by the hypothesis on
$X$. Now $\bigcup\mathcal A=Z$, so the result follows from the
corresponding union theorem for
[σ-compactness](vietoris-sigma-compact-union.md),
[Menger selection](vietoris-menger-union.md) or
[Hurewicz selection](vietoris-hurewicz-union.md).

In general take a countable compact cover $(K_n)$ of $Y$ and use
[countable additivity](projective-selection-countable-covers.md)
on the subspaces $X\times K_n$. $\blacksquare$
