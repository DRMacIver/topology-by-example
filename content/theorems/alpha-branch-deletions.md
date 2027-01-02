---
name: 'Persistence of $\alpha_2$ after deleting branches'
kind: general
concerns:
  properties: [alpha-1-5, alpha-2, pseudonormal]
  operators: [one-point-compactification]
status: lean
lean: TopologyByExample.Alpha.Branch.lambdaPrime_iff_deletions
---
## Statement

For $T\subseteq 2^{\mathbb N}$ denote by $K(T)$ the compactified
[Ψ-space](../families/psi-spaces/index.md) of its branches. The
following conditions are equivalent.

1. $T$ is a [$\lambda'$-set](alpha-branch-lambda.md).
2. $K(T\setminus C)$ has [$\alpha_2$](../properties/alpha-2.md)
   for every countable $C\subseteq 2^{\mathbb N}$.

Only $C\cap T$ is deleted. Deleting labels changes the space at
infinity by a [quotient operation](alpha-branch-delete-quotient.md).

## Proof

*From $\lambda'$ to deletions.* The $\lambda'$ condition passes
to every $Y\subseteq T$, since the same ambient $G_\delta$ works.
Thus $K(Y)$ has $\alpha_2$ by the
[$\lambda'$ criterion](alpha-branch-lambda.md). Take $Y=T\setminus C$.

*From deletions to $\lambda'$.* Take any countable
$C\subseteq 2^{\mathbb N}$. Apply the
[missing-path test](alpha-branch-two.md) to $T\setminus C$.
It gives an ambient $G_\delta$ containing $C$ and missing
$T\setminus C$, precisely as required. $\blacksquare$

## Consequences

The proof permits arbitrary deletions in condition 2. By the
[$\lambda'$ criterion](alpha-branch-lambda.md) both conditions
are equivalent to $\alpha_2$ on $K(T)$ together with
[pseudonormality](../properties/pseudonormal.md) of
$K(T)\setminus\{\infty\}$.

Whenever a deletion destroys $\alpha_2$, the original puncture
therefore fails pseudonormality. Moreover $K(T)$ must fail
[$\alpha_{1.5}$](../properties/alpha-1-5.md), since this would
[imply Borel bounds](alpha-branch-borel.md), making each countable
subset of $T$ a relative
[$G_\delta$](lower-semicontinuous-borel-bounds.md) and hence the
[puncture pseudonormal](psi-branches-pseudonormal.md).
Under $\mathfrak t=\mathfrak b$ or $\mathfrak b<\mathfrak d$,
the [tower quotient](alpha-branch-tower.md) gives an example
with only countably many deleted labels.
