---
name: Winning the $k$-Rothberger game gives the Alster property
kind: implication
hypotheses: [strategically-k-rothberger]
conclusion: alster
status: lean
lean: TopologyByExample.Alster.of_strategicallyKRothberger
---
## Statement

Every [strategically $k$-Rothberger](../properties/strategically-k-rothberger.md) space is [Alster](../properties/alster.md).

## Proof

Use the [compact-set test](alster-compact-gdelta-covers.md).
Given a family of $G_\delta$ sets covering each compact subset by
one member, apply the [single-selection theorem](strategic-single-selection-gdelta-covers.md)
with compact targets. The resulting countable family still covers
each compact subset by one member and hence covers all points. $\blacksquare$
