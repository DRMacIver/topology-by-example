---
name: 'Pseudonormality, $\alpha_2$ and $\lambda^\prime$-sets'
kind: general
concerns:
  properties: [alpha-2, pseudonormal]
  operators: [one-point-compactification]
status: lean
lean: TopologyByExample.Alpha.Branch.lambdaPrime_iff_pseudonormal_two
---
## Statement

Let $T\subseteq 2^{\mathbb N}$ and let $K(T)$ be the compactified
[Ψ-space](../families/psi-spaces/index.md) of its branches. Then
$T$ is a $\lambda'$-set if and only if $K(T)$ has
[$\alpha_2$](../properties/alpha-2.md) and the punctured space
$K(T)\setminus\{\infty\}$ is
[pseudonormal](../properties/pseudonormal.md).

A *$\lambda'$-set* here means a set $T$ such that every countable
$C\subseteq 2^{\mathbb N}$ is a relative
[$G_\delta$](../glossary/g-delta-and-f-sigma-sets.md) in $T\cup C$.

## Proof

[Pseudonormality of the puncture](psi-branches-pseudonormal.md)
is equivalent to the $\lambda$ condition, that each countable subset
of $T$ is a relative $G_\delta$. The latter is precisely the
following stronger form of the
[present-path test for $\alpha_2$](alpha-branch-two.md).

For every sequence $y_n\in T$ there are thresholds $b(n)$ such
that each $x\in T$ satisfies
$$
x\ne y_n,\qquad d(x,y_n)\ge b(n)
$$
together for only finitely many $n$, where $d$ is the first
coordinate of disagreement.

Indeed, for a $\lambda$-set take decreasing relative open sets
$U_n$ with intersection $\{y_i:i\in\mathbb N\}$. Choose the
cylinder of length $b(n)$ about $y_n$ inside $U_n$ relative to
$T$, excluding every earlier centre different from $y_n$. A label
outside the intersection eventually misses all the cylinders.
An earlier centre can occur in a later cylinder only when it
equals its centre. Conversely, enumerate any nonempty countable
subset with infinite repetitions. The set of points belonging
to infinitely many of the resulting relative cylinders is
precisely this subset and is a $G_\delta$. The empty subset is
already a $G_\delta$.

*From $\lambda'$ to both properties.* The missing-path test
and the $\lambda$ condition follow at once from $\lambda'$.
For the present-path test take in any prescribed infinite set
of levels all levels above the threshold. This gives $\alpha_2$
as well as pseudonormality of the puncture.

*From the two properties to $\lambda'$.* Given any countable
$C$, use the $\lambda$ condition to cut out $C\cap T$ in $T$ by an ambient
$G_\delta$ and the missing-path test to enclose $C\setminus T$
in another $G_\delta$ avoiding $T$. Their union witnesses $\lambda'$. $\blacksquare$

The same condition characterises
[persistence of $\alpha_2$ after deletions](alpha-branch-deletions.md).
