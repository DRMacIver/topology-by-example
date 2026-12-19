---
name: Countable minimal closed sets from countable dispersion
kind: general
concerns:
  properties: [has-countable-dispersion-set, countably-metacompact]
status: lean
lean: TopologyByExample.DispersionMinimal.minimal
---
## Statement

Let $X$ be a [countably metacompact](../properties/countably-metacompact.md) space
with a [countable dispersion set](../properties/has-countable-dispersion-set.md).
Every point closure in $X$ contains a countable closed class of topologically
indistinguishable points.

## Proof

Let $x\in X$. Its closure contains a point $a$ with
[countable closure](dispersion-countable-point-closure.md).
Write $K=\overline{\{a\}}$. Countable metacompactness makes $K$
[countably compact](t0-meta-lindelof-countably-metacompact-nonempty-implies-has-closed-point.md).
Indeed, if a countable open cover of $K$ has no finite subcover,
the successive remainders form decreasing nonempty closed sets with empty
intersection. Countable metacompactness gives open supersets with empty
intersection, yet each contains $a$ because it meets $K$.

As $K$ is countable it is compact. By compactness the intersection of any
chain of nonempty closed subsets of $K$ is nonempty. Choose a minimal
nonempty closed subset $F$ of $K$ by Zorn's lemma. Each point of $F$ has
closure exactly $F$, so $F$ is an indistinguishability class. It is
countable and contained in $\overline{\{x\}}$. $\blacksquare$
