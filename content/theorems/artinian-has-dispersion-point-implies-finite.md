---
name: 'Artinian spaces with a dispersion point are finite'
kind: implication
hypotheses: [artinian, has-dispersion-point]
conclusion: finite
status: lean
lean: TopologyByExample.ArtinianSpace.finite_of_dispersion
cross_ids:
  pi-base: [T000829]
---
## Statement

Every [Artinian](../properties/artinian.md) space with a [dispersion point](../properties/has-dispersion-point.md) is finite.

## Proof

Let $Y$ be the complement of a dispersion point. Among the closures in
the whole space of finite subsets of $Y$, choose a maximal one,
$\overline F$. This is possible by applying the Artinian condition to
their complements. For each $y\in Y$, adjoining $y$ to $F$ cannot enlarge
its closure, so $F$ is dense in $Y$. But $Y$ is totally disconnected,
hence $T_1$, so $F$ is closed in $Y$. Thus $Y=F$ is finite. $\blacksquare$
