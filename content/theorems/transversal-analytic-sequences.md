---
name: 'Analytic convergence of sequences gives the full transversal dichotomy'
kind: general
concerns:
  properties: [full-transversal-dichotomy, partial-transversal-dichotomy]
  spaces: [baire-space, cantor-set, star-branch-space]
status: lean
lean: TopologyByExample.Alpha.fullAt_of_analytic_sequences
---
## Statement

Fix $x\in X$. Suppose that for every injection $f\colon\mathbb N\to X$
whose range contains $x$, the set
$$
 \mathcal S_{x,f}=\{u\in\mathbb N^{\mathbb N}\mid f(u(n))\to x\}
$$
is [analytic](../glossary/analytic-and-projective-sets.md) in
[Baire space](../spaces/baire-space/index.md). Then the
[full transversal dichotomy](../properties/full-transversal-dichotomy.md)
holds at $x$.

## Proof

For each such $f$ the [equivalence of analyticity for the two codes](alpha-convergence-definability.md)
gives analyticity of
$$
 \mathcal C_{x,f}=\{I\subseteq\mathbb N\mid f[I]\text{ converges to }x\}
$$
in [Cantor space](../spaces/cantor-set/index.md). Here convergence
of a set means that each neighbourhood misses only finitely many
of its points.

In this case the reduction has a simple form. Fix $k$ with $f(k)=x$
and set $u_I(n)=n$ for $n\in I$ and $u_I(n)=k$ otherwise. The
map $I\mapsto u_I$ is continuous, since each coordinate reads
one bit. As $f$ is injective, each point of $f[I]$ other than
$x$ appears exactly once in the sequence $f(u_I(n))$. Thus
$I\in\mathcal C_{x,f}$ exactly when $u_I\in\mathcal S_{x,f}$.

The [analytic test on countable subsets](transversal-analytic-supports.md)
now gives the dichotomy. $\blacksquare$

## The space of stars and branches

At the root of the [space of stars and branches](../spaces/star-branch-space/index.md),
the converging sets have [$F_\sigma$ codes for every $f$](../spaces/star-branch-space/results/convergence-codes.md).
These are [Borel](../glossary/g-delta-and-f-sigma-sets.md) and
hence [analytic](../glossary/analytic-and-projective-sets.md).
The [same equivalence](alpha-convergence-definability.md) therefore
gives analytic convergence of sequences at the root. This proves
the full dichotomy there, and the other points are isolated.
The [partial transversal dichotomy fails at the root](../spaces/star-branch-space/partial-transversal-dichotomy.md),
as witnessed by the family of all stars. $\blacksquare$
