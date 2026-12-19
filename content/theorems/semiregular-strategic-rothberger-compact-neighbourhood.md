---
name: A compact neighbourhood from the Rothberger game and semiregularity
kind: implication
hypotheses: [semiregular, strategically-rothberger, second-category]
conclusion: ~nowhere-locally-compact
status: lean
lean: TopologyByExample.SatE.not_nowhere_of_strategicallyRothberger
---
## Statement

In a [semiregular](../properties/semiregular.md)
[strategically Rothberger](../properties/strategically-rothberger.md)
space of [second category](../properties/second-category.md),
some point has a compact neighbourhood. Thus the space cannot be
[nowhere locally compact](../properties/nowhere-locally-compact.md).

## Proof

There is a point $p$ whose regular open neighbourhoods all contain
a [common nonempty open set](second-category-strategic-rothberger-region.md)
$W$. By semiregularity every open neighbourhood of $p$ contains $W$.
The intersection of these neighbourhoods is compact, since in any
open cover of it a member containing $p$ already covers it. It is
therefore a compact neighbourhood of each point in $W$. $\blacksquare$
