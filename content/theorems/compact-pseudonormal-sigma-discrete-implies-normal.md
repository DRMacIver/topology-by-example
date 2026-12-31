---
name: Compact σ-discrete pseudonormal spaces are normal
kind: implication
hypotheses: [pseudonormal, sigma-discrete, compact]
conclusion: normal
status: lean
lean: TopologyByExample.PseudonormalSpace.normal_of_compact_sigmaDiscrete
---
## Statement

Every [compact](../properties/compact.md),
[σ-discrete](../properties/sigma-discrete.md),
[pseudonormal](../properties/pseudonormal.md) space is
[normal](../properties/normal.md).

## Proof

Let $q:X\to X_0$ be the [Kolmogorov quotient](../operators/kolmogorov-quotient.md).
Every discrete subspace meets each fibre in at most one point, since
two points of the same fibre belong to exactly the same open sets.
Thus σ-discreteness makes every fibre countable, so
[pseudonormality passes to $X_0$](kolmogorov-quotient-pseudonormal-countable-fibres.md).

The quotient is [compact](kolmogorov-quotient-compact.md) and $T_0$.
Let $A,B$ be disjoint closed subsets of $X_0$. For each $a\in A$,
the compact subspace $\overline{\{a\}}$ has a
[closed point](compact-t0-nonempty-implies-has-closed-point.md).
This point is closed in $X_0$ and belongs to $A$. Separate it from
$B$ by disjoint open sets $U_a,V_a$. Since the point belongs to
$\overline{\{a\}}$, we have $a\in U_a$.

Finitely many $U_a$ cover $A$. Their union and the intersection of
the corresponding $V_a$ separate $A$ and $B$. Thus $X_0$ is normal,
so [$X$ is normal](kolmogorov-quotient-normal.md). $\blacksquare$
