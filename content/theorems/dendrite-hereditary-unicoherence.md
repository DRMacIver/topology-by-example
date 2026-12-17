---
name: Dendrites and hereditary unicoherence
kind: general
status: lean
lean: TopologyByExample.hereditarilyUnicoherentSpace_iff_noSimpleClosedCurve
references:
- source: nadler-continuum-theory
  locator: 10.1, 10.35, pp. 165, 181
---
## Statement

A compact [connected](../properties/connected.md) [metrizable](../properties/metrizable.md) [locally connected](../properties/locally-connected.md) space is [hereditarily unicoherent](hereditary-unicoherence-inverse-limits.md) if and only if it contains no [simple closed curve](no-circle-unique-arcs.md). A *dendrite* is a nonempty compact connected metrizable locally connected space containing no simple closed curve.

## Proof

*Hereditary unicoherence excludes simple closed curves.* If $X$ contained a subspace homeomorphic to the unit circle $S^1$, its two closed semicircles would be compact connected subsets of $X$ whose intersection consists of two distinct points. Because $X$ is metrizable (hence Hausdorff), a two-point set is disconnected, contradicting hereditary unicoherence.

*Absence of simple closed curves gives hereditary unicoherence.* If $X$ is empty, every intersection of subsets of $X$ is empty and connected. Suppose $X$ is nonempty. Because $X$ is compact and metrizable, it is completely metrizable, so it is [locally path connected](completely-metrizable-locally-connected-implies-locally-path-connected.md) and [injectively path connected](peano-continua-injectively-path-connected.md). Let $A, B \subseteq X$ be compact connected subsets. If $A \cap B$ has at most one point, it is connected. Otherwise, any two distinct points $x, y \in A \cap B$ are joined by an arc in $X$, and since $X$ contains no simple closed curve, each of $A$ and $B$ [contains that arc](no-circle-connected-sets-contain-arcs.md). Thus any two points of $A \cap B$ lie in a connected subset of $A \cap B$, so $A \cap B$ is connected. $\blacksquare$
