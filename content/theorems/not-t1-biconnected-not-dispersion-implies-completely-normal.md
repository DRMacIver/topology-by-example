---
name: Non-T₁ dispersion-free biconnected spaces are completely normal
kind: implication
hypotheses: [~t1, biconnected, ~has-dispersion-point]
conclusion: completely-normal
status: lean
lean: TopologyByExample.completelyNormalSpace_of_not_t1_biconnected_not_dispersion
---
## Statement

Every [biconnected](../properties/biconnected.md) space that is neither
[T₁](../properties/t1.md) nor possesses a
[dispersion point](../properties/has-dispersion-point.md) is
[completely normal](../properties/completely-normal.md).

## Proof

As shown in the proof that every such space is
[finite](not-t1-biconnected-not-dispersion-implies-finite.md), any non-T₁ biconnected
space without a dispersion point has exactly three points. Every space with at most
three points is completely normal: if $A$ and $B$ are separated subsets, then either
one is empty or one is a singleton $\{x\}$ and the other is contained in the open set
$X \setminus \overline{\{x\}}$, while $x$ lies in the open set $X \setminus \overline{B}$,
and any two subsets of a three-point space with disjoint closures leave at most one
point outside $A \cup B$, which can be checked directly against the open closures of
$A$ and $B$. $\blacksquare$
