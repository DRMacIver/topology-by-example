---
name: Completely Baire spaces with a σ-point-finite base are quasi-sober
kind: implication
hypotheses: [completely-baire, sigma-point-finite-base]
conclusion: quasi-sober
status: lean
lean: TopologyByExample.CompletelyBaire.quasiSober_of_sigmaPointFinite
---
## Statement

Every [completely Baire](../properties/completely-baire.md) space
with a [σ-point-finite base](../properties/sigma-point-finite-base.md)
is [quasi-sober](../properties/quasi-sober.md).

## Proof

Let $F$ be an irreducible closed set. All nonempty relatively open sets
are dense in $F$. Since $F$ is Baire, every countable family of open
sets meeting $F$ has a common point in $F$.

Write the base as a countable union of point-finite families.
Only finitely many members of each family meet $F$, for otherwise
a sequence of distinct members meeting $F$ would have a common point.
Thus only countably many basic open sets meet $F$.

Take a point $x\in F$ common to all these basic open sets. Every
neighbourhood of every point of $F$ contains $x$, so
$\overline{\{x\}}=F$. $\blacksquare$
