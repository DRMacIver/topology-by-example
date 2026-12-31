---
name: Point-countable bases in R₀ Lindelöf Σ-spaces
kind: implication
hypotheses: [point-countable-base, r0, lindelof-sigma]
conclusion: second-countable
status: lean
lean: TopologyByExample.HasPointCountableBase.secondCountable_of_lindelofSigma
references:
  - {source: li-lin-lin-2015-charming, locator: "Theorem 3.17", note: "the result for Tychonoff spaces, cited there to a survey by Gruenhage"}
---
## Statement

An [R₀](../properties/r0.md) [Lindelöf Σ-space](../properties/lindelof-sigma.md)
with a [point-countable base](../properties/point-countable-base.md) is
[second countable](../properties/second-countable.md).

## Proof

Let $\mathcal N$ be a countable network modulo a compact cover
$\mathcal K$ of $X$. Given $x\in X$ and an open cover $\mathcal C$
of $X$, choose $K\in\mathcal K$ containing $x$. Finitely many members
of $\mathcal C$ cover $K$. Their union $W$ is open, so some
$A\in\mathcal N$ satisfies $K\subseteq A\subseteq W$. Thus $A$ contains
$x$ and the same finite family covers $A$. The
[finite subcover criterion](point-countable-base-finite-subcovers.md)
shows that the given base is countable. $\blacksquare$
