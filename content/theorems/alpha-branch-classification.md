---
name: 'The $\alpha$-hierarchy for compactified branches with a pseudonormal puncture'
kind: general
concerns:
  properties: [alpha-1, alpha-1-5, alpha-2, alpha-3, alpha-4, pseudonormal, strictly-frechet-urysohn, hurewicz]
  operators: [one-point-compactification]
status: lean
lean: TopologyByExample.Alpha.Branch.classification
---
## Statement

For $T\subseteq 2^{\mathbb N}$, take the
[Ψ-space](../families/psi-spaces/index.md) of the branches
$A_x=\{x\mathbin{\upharpoonright}n:n\in\mathbb N\}$ for $x\in T$.
Write $K(T)$ for its [one-point compactification](../operators/one-point-compactification.md).
Suppose the punctured space $K(T)\setminus\{\infty\}$ is
[pseudonormal](../properties/pseudonormal.md), equivalently $T$ is
[a $\lambda$-set](psi-branches-pseudonormal.md).

Each property in the left column is equivalent to the condition
on its right.

| Property of $K(T)$ | Exact condition on $T$ |
| --- | --- |
| [$\alpha_1$](../properties/alpha-1.md), [$\alpha_{1.5}$](../properties/alpha-1-5.md) | Every Borel map $T\to\mathbb N^{\mathbb N}$ has eventually bounded range |
| [$\alpha_2$](../properties/alpha-2.md), [strictly Fréchet–Urysohn](../properties/strictly-frechet-urysohn.md) | $T$ is a $\lambda'$-set |
| [$\alpha_3$](../properties/alpha-3.md) | Always |

A *$\lambda'$-set* is a set $T$ such that every countable
$C\subseteq 2^{\mathbb N}$ is a relative $G_\delta$ in $T\cup C$.
The first condition is [Borel Hurewicz selection](borel-selection-images.md).

## Proof

The [Borel bound criterion](alpha-branch-borel.md) works for
arbitrary $T$. So does the third row. Indeed, the punctured space
[admits a continuous injection into a Cantor square](psi-branches-submetrizable.md).
It has compact neighbourhoods given by singletons at isolated
points and whole branches together with their tips at the other
points. Thus its [one-point compactification has $\alpha_3$](one-point-submetrizable-alpha-3.md).

The [two tests for $\alpha_2$](alpha-branch-two.md) concern missing
and present paths. On a $\lambda$-set the second test is automatic
and the first [amounts to $\lambda'$](alpha-branch-lambda.md).
The space is [strongly Fréchet–Urysohn](psi-branches-compact-strong.md),
so [adding $\alpha_2$ gives strict Fréchet selection](frechet-urysohn-alpha-2-implies-strictly-frechet-urysohn.md),
which in turn [implies $\alpha_2$](strictly-frechet-urysohn-implies-alpha-2.md).
$\blacksquare$

## Consequences

* The first gap, $\alpha_{1.5}$ without $\alpha_1$, never
  occurs in this construction and
  [$\alpha_4$ follows from $\alpha_3$](alpha-3-implies-alpha-4.md).
* If the puncture is [normal](../properties/normal.md), the first
  test reduces to $|T|<\mathfrak b$, where $\mathfrak b$ is the
  [bounding number](bounding-dominating-splitting-numbers.md).
  Indeed normality [means that $T$ is a $Q$-set](psi-branches-normal.md).
  Every map on it is Borel. If $|T|\ge\mathfrak b$, assign the
  members of an [unbounded family](bounding-scales.md) of size
  $\mathfrak b$ to distinct labels and send the other labels to
  zero. Below $\mathfrak b$ every image is bounded.
* If Cantor space contains a $\lambda'$-set of size at least
  $\mathfrak b$,
  [homeomorphic sets of labels](alpha-branch-twins.md) can give
  $\alpha_2$ without $\alpha_{1.5}$ and $\alpha_3$ without
  $\alpha_2$ respectively.
* [Complete normality](alpha-branch-normal-size.md) gives separate
  existence criteria for those two gaps.
