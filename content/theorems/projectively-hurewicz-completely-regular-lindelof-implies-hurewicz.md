---
name: Testing the Hurewicz property on separable metrizable images
kind: implication
hypotheses: [completely-regular, lindelof, projectively-hurewicz]
conclusion: hurewicz
status: lean
lean: TopologyByExample.ProjectivelyHurewicz.hurewicz
---
## Statement

Every [completely regular](../properties/completely-regular.md) [Lindelöf](../properties/lindelof.md)
space that is [projectively Hurewicz](../properties/projectively-hurewicz.md) is [Hurewicz](../properties/hurewicz.md).

## Proof

Take a sequence $(\mathcal U_n)$ of open covers. For nonempty $X$,
the [countable family of functions](projectively-menger-completely-regular-lindelof-implies-menger.md)
gives a continuous surjection $e:X\to Y$ onto a separable metrizable
space and open covers $(V_{n,k})_k$ of $Y$ with
$e^{-1}(V_{n,k})\subseteq U_{n,k}$ for designated
$U_{n,k}\in\mathcal U_n$. Apply [indexed Hurewicz selection](hurewicz-indexed-selections.md)
in $Y$ to get finite sets $F_n$ of indices. For each $x$, the point
$e(x)$ is eventually in $\bigcup_{k\in F_n}V_{n,k}$, so $x$ is
eventually in $\bigcup_{k\in F_n}U_{n,k}$. This gives the required
selection. If $X$ is empty, take empty selections. $\blacksquare$
