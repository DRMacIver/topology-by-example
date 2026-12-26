---
name: The Rothberger game at a cofinite point
kind: transfer
operator: cofinite-point
clauses:
  - [result.strategically-rothberger]
status: lean
lean: TopologyByExample.CofinitePoint.strategicRothberger
references:
  - source: caruvana-clontz-holshouser-2024-selection
    locator: '§5, Example 5.1'
    note: 'Compare the strategy for the Fortissimo space, where the first choice can leave countably many points.'
---
## Statement

Every [cofinite-point extension](../operators/cofinite-point.md) is
[strategically Rothberger](../properties/strategically-rothberger.md).

## Proof

The second player first chooses a member of the cover containing the new
point. List the finitely many points missed by this choice and in each
subsequent inning cover the next point on the list. Once the list is
exhausted any legal choices will do. $\blacksquare$
