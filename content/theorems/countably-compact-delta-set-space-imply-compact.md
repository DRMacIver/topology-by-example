---
name: Countably compact $\Delta$-spaces are compact
kind: implication
hypotheses: [countably-compact, delta-set-space]
conclusion: compact
status: lean
lean: TopologyByExample.DeltaSetSpace.compact_of_countablyCompact
references:
  - source: juhasz-et-al-2025-delta
    locator: Theorem 2.3
    note: The theorem there assumes $T_3$. The argument here uses no separation axiom.
---
## Statement

Every [countably compact](../properties/countably-compact.md)
[$\Delta$-space](../properties/delta-set-space.md) is
[compact](../properties/compact.md).

## Proof

Suppose $X$ is not compact. The complements of the members of an
open cover with no finite subcover form a family of closed sets
with the finite intersection property and empty total intersection.
Extend it by Zorn's lemma to a maximal such family. The union of
a chain retains the finite intersection property, since any finite
selection occurs together at some stage.

A [subfamily of least cardinality with empty intersection](delta-set-space-closed-family-bounds.md)
can be indexed by a well-ordered set $I$ such that the intersection
through each index is nonempty. Moreover, sequences in $I$ and maps
from sequences in any bounded initial segment into $I$ have strictly
bounded ranges. The [diagonal argument with cluster points](delta-set-space-closed-family-diagonal.md)
now gives a point in the total intersection, a contradiction.
$\blacksquare$
