---
name: Countable functionally Hausdorff spaces are submetrizable
kind: implication
hypotheses: [countable, functionally-hausdorff]
conclusion: submetrizable
axioms: []
status: lean
lean: TopologyByExample.submetrizableSpace_of_countable_of_functionallyHausdorffSpace
---
## Statement

Every [countable](../properties/countable.md)
[functionally Hausdorff](../properties/functionally-hausdorff.md) space is
[submetrizable](../properties/submetrizable.md).

## Proof

Let $X$ be a countable functionally Hausdorff space, and let
$P = \{(x, y) \in X \times X : x \ne y\}$. Because $X$ is countable, $P$ is countable.
For each $p = (x, y) \in P$, functional Hausdorffness provides a continuous function
$f_p : X \to \mathbb{R}$ with $f_p(x) \ne f_p(y)$.

The diagonal evaluation map $e : X \to \mathbb{R}^P$ given by $e(z)(p) = f_p(z)$ is
continuous (each coordinate is continuous) and injective (distinct points $x, y$ differ
at coordinate $(x, y)$). Because $P$ is countable, the product $\mathbb{R}^P$ is
metrizable; pulling back the topology of $\mathbb{R}^P$ along $e$ yields a coarser
metrizable topology on $X$. $\blacksquare$
