---
name: The refined Stone–Čech product reflects countable metacompactness
kind: transfer
operator: h-closed-envelope
clauses:
  - [~arg1.tychonoff-space, ~result.countably-metacompact, arg1.countably-metacompact]
status: lean
lean: TopologyByExample.HClosedEnvelope.countablyMetacompact
---
## Statement

If $X$ is [Tychonoff](../properties/tychonoff-space.md) and its
[refined Stone–Čech product](../operators/h-closed-envelope.md) is
[countably metacompact](../properties/countably-metacompact.md), then $X$
is countably metacompact.

## Proof

By the [closed embedding theorem](h-closed-envelope-embedding.md), $X$
is homeomorphic to a closed subspace of the refined product.
For nonempty $X$, a countable open cover of it extends to one of the whole space by adjoining
the complement to open representatives of the members. Restrict a point-finite
open refinement to the closed subspace. The empty space is countably metacompact trivially. $\blacksquare$
