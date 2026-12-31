---
name: 'Computing the $\alpha$-properties of a compactified Ψ-space on the integers'
kind: general
concerns:
  properties: [alpha-1, alpha-1-5, alpha-2, alpha-3, alpha-4, compact, countable]
status: lean
lean: TopologyByExample.Alpha.Psi.space_iff
---
## Statement

For an almost disjoint family $\mathcal A$ of infinite subsets of
$\mathbb N$, make all nonzero natural numbers isolated. A set containing
$0$ is open exactly when it almost contains every set meeting each
$a\in\mathcal A$ finitely. This space and the
[one-point compactification](../operators/one-point-compactification.md)
of the [Ψ-space](../families/psi-spaces/index.md) of $\mathcal A$ agree
on all five properties from [$\alpha_1$](../properties/alpha-1.md) to
[$\alpha_4$](../properties/alpha-4.md).

## Proof

A set converges to $0$ precisely when it meets each $a$ finitely.
Sufficiency follows from the definition. For necessity use the
neighbourhoods $\{0\}\cup(\mathbb N\setminus a)$. So the
[criterion at infinity](compact-psi-convergence.md) and the
[injection test](alpha-injection-test.md) give agreement at $0$
and $\infty$. The injection sends each integer to the corresponding
isolated point of the Ψ-space.

All other points of either space have a countable neighbourhood base,
so they satisfy all five conditions. Indeed, intersect row $n$ with
the $n$th member of a decreasing base and take the union. $\blacksquare$
