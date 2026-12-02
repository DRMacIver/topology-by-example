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

A compact connected metrizable locally connected space is
[hereditarily unicoherent](hereditary-unicoherence-inverse-limits.md)
if and only if it contains no [simple closed curve](no-circle-unique-arcs.md).
A *dendrite* is a nonempty compact connected metrizable locally connected
space containing no simple closed curve.

## Proof

*Hereditary unicoherence excludes simple closed curves.* If an embedded
circle were present, its two closed semicircles would be compact connected
subsets whose intersection consists of two distinct points. This intersection
is disconnected, contrary to hereditary unicoherence.

*Absence of simple closed curves gives hereditary unicoherence.* The space
is [locally path connected](completely-metrizable-locally-connected-implies-locally-path-connected.md)
and [arc connected](peano-continua-arc-connected.md). Let $A,B$ be compact
connected subsets. Any two distinct points of $A\cap B$ can be joined by an
arc, and each of $A$ and $B$ [contains that arc](no-circle-connected-sets-contain-arcs.md).
Thus any two points of the intersection lie in a connected subset of the
intersection, so the intersection is connected. Empty and singleton
intersections are connected as well. $\blacksquare$
