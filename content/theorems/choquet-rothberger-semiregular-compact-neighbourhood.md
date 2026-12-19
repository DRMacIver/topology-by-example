---
name: A compact neighbourhood in nonempty semiregular strongly Choquet Rothberger spaces
kind: implication
hypotheses: [strongly-choquet, semiregular, rothberger, ~empty-space-property]
conclusion: ~nowhere-locally-compact
status: lean
lean: TopologyByExample.SatE.not_nowhere_of_choquet_rothberger
lean_proof: "@TopologyByExample.SatE.not_nowhere_of_choquet_rothberger X t h1 h2 h3 (not_isEmpty_iff.mp h4)"
---
## Statement

In a nonempty [strongly Choquet](../properties/strongly-choquet.md)
[semiregular](../properties/semiregular.md)
[Rothberger](../properties/rothberger.md) space, some point has
a compact neighbourhood. Thus the space cannot be
[nowhere locally compact](../properties/nowhere-locally-compact.md).

## Proof

There is a point $p$ whose regular open neighbourhoods all contain
a [common nonempty open set](choquet-rothberger-regular-open-region.md)
$W$. By semiregularity the intersection of all open neighbourhoods
of $p$ contains $W$. This intersection is compact, since a member
containing $p$ in any open cover of it already covers it. It is a
compact neighbourhood of each point of $W$. $\blacksquare$
