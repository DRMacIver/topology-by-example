---
name: Every cofinite-point extension is strategically Rothberger
kind: transfer
operator: cofinite-point
clauses:
  - [result.strategically-rothberger]
status: lean
lean: TopologyByExample.CofinitePoint.strategicallyRothberger
---
## Statement

Every [cofinite-point extension](../operators/cofinite-point.md)
is [strategically Rothberger](../properties/strategically-rothberger.md).

## Proof

First choose a cover member containing the added point. Only finitely
many points remain uncovered. List them and cover them one at a time
on subsequent turns. Once all are covered, make arbitrary legal choices.
$\blacksquare$
