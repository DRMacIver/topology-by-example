---
name: Compactness from locally constant maps and countably compact point closures
kind: general
concerns:
  properties: [sigma-discrete, pseudonormal, core-compact, weakly-locally-compact,
    countably-compact, compact]
  operators: [kolmogorov-quotient]
status: lean
lean: TopologyByExample.PseudonormalSpace.compact_of_sigmaDiscrete_point_closures
---
## Statement

Let $X$ be [σ-discrete](../properties/sigma-discrete.md) and
[pseudonormal](../properties/pseudonormal.md), and suppose it is
[core-compact](../properties/core-compact.md) or
[weakly locally compact](../properties/weakly-locally-compact.md).
Suppose also that every singleton closure is
[countably compact](../properties/countably-compact.md) and every
locally constant map $X\to\mathbb N$ has finite image. Then $X$ is
[compact](../properties/compact.md).

## Proof

Pass to the [Kolmogorov quotient](../operators/kolmogorov-quotient.md)
$q:X\to Y$. Each discrete subspace of $X$ meets each fibre in at most
one point, so each fibre is countable. Thus
[$Y$ is pseudonormal](kolmogorov-quotient-pseudonormal-countable-fibres.md).
Choosing one point in each fibre embeds $Y$ as a subspace of $X$,
since open sets are unions of fibres. In particular $Y$ is σ-discrete.
Both [core compactness](kolmogorov-quotient-core-compact.md) and
[weak local compactness](kolmogorov-quotient-weakly-locally-compact.md)
pass to $Y$. A locally constant map $Y\to\mathbb N$ has the same image
as its composite with $q$. Hence
[$Y$ is limit point compact](sigma-discrete-locally-constant-limit-point.md).

Since $q$ is continuous and closed,
$\overline{\{q(x)\}}=q(\overline{\{x\}})$ is countably compact.
It is σ-discrete and therefore
[compact](countably-compact-sigma-discrete-imply-compact.md). As a
nonempty compact $T_0$ space it has a
[closed point](compact-t0-nonempty-implies-has-closed-point.md), which
is closed in $Y$ as well.

If a countable open cover $(U_n)$ of $Y$ has no finite subcover,
choose $y_n$ outside the first $n$ members. A closed point $z_n$ of
$Y$ in $\overline{\{y_n\}}$ also misses those members. Each $U_i$
contains only finitely many terms $z_n$, so their range is infinite.
At any point take a cover member containing it and delete the finitely
many range points in that member other than the point itself. The
resulting open neighbourhood rules out accumulation, a contradiction.

Thus $Y$ is countably compact, hence
[compact by σ-discreteness](countably-compact-sigma-discrete-imply-compact.md).
It follows that [$X$ is compact](kolmogorov-quotient-compact.md).
$\blacksquare$
