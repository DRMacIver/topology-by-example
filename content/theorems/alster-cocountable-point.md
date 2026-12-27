---
name: A point with cocountable neighbourhoods gives the Alster property
kind: general
concerns: {properties: [alster]}
status: lean
lean: TopologyByExample.Alster.of_cocountable_point
---
## Statement

If some point $x$ of a space has only neighbourhoods with countable
complement, then the space is [Alster](../properties/alster.md).

## Proof

Take a family of $G_\delta$ sets containing each compact subset in a
single member. Pick a member containing $x$. Its complement is a countable
union of countable sets, so one more choice for each point outside this
member completes a countable subcover. Apply the
[Alster cover criterion](alster-compact-gdelta-covers.md). $\blacksquare$
