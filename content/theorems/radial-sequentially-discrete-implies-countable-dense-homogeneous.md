---
name: Radial sequentially discrete spaces are countable dense homogeneous
kind: implication
hypotheses: [radial, sequentially-discrete]
conclusion: countable-dense-homogeneous
status: lean
lean: TopologyByExample.radial_sequentiallyDiscrete_countableDenseHomogeneous
---
## Statement

Every [radial](../properties/radial.md) [sequentially discrete](../properties/sequentially-discrete.md) space is [countable dense homogeneous](../properties/countable-dense-homogeneous.md).

## Proof

We show that the only countable dense subset of such a space $X$ is $X$ itself, so that the identity maps any countable dense set onto any other. Let $D$ be countable and dense and suppose $x \notin D$. Then $x \in \overline{D}$, and by radiality there is a nonempty well-ordered subset $S \subseteq D$ converging to $x$. As $S$ is countable, either it has a greatest element $m$, and the constant sequence $m, m, \dots$ converges to $x$, or it has no greatest element and has a cofinal sequence converging to $x$. In both cases a sequence in $D$ converges to $x$, and sequential discreteness forces $x \in D$, a contradiction. $\blacksquare$
