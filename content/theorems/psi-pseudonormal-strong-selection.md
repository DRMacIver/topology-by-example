---
name: 'Pseudonormal punctures give strong Fréchet selection on every subfamily compactification'
kind: general
concerns:
  properties: [alpha-2, alpha-4, pseudonormal, frechet-urysohn, strongly-frechet-urysohn, strictly-frechet-urysohn]
  operators: [one-point-compactification]
status: lean
lean: TopologyByExample.PsiPartitions.Data.strong_subfamily_of_pseudonormal
---
## Statement

Let $\mathcal A$ be an almost disjoint family of infinite subsets
of $\mathbb N$. If its [Ψ-space](../families/psi-spaces/index.md) is
[pseudonormal](../properties/pseudonormal.md), the compactified
Ψ-space of every subfamily is
[strongly Fréchet–Urysohn](../properties/strongly-frechet-urysohn.md).

## Proof

Take $T\subseteq\mathbb N$ on which infinitely many members have
infinite trace. Choose distinct such members $a_n$ and apply the
[uniform tails criterion](psi-pseudonormal-uniform-tails.md).
Choose $k_n\in T\cap a_n$ beyond the assigned cut $g(n)$.
Then $k_n\to\infty$ in the compactification. Since $k_n>n$, the
range is infinite. It meets every trace finitely.

This is exactly the [infinite trace criterion](alpha-4-psi-deletions.md)
giving strong Fréchet selection on every subfamily compactification. $\blacksquare$

If in addition the compactification of the original family has
[$\alpha_2$](../properties/alpha-2.md), then every subfamily
compactification is
[strictly Fréchet–Urysohn](../properties/strictly-frechet-urysohn.md). Indeed use
[persistence of $\alpha_2$ on subfamilies](alpha-psi-countable-deletions.md).
In a Fréchet–Urysohn space $\alpha_2$
[implies strict selection](frechet-urysohn-alpha-2-implies-strictly-frechet-urysohn.md).

The [tower quotient](alpha-branch-tower.md) exhibits the loss of
strict selection when the original puncture lacks pseudonormality,
under either $\mathfrak t=\mathfrak b$ or $\mathfrak b<\mathfrak d$.
