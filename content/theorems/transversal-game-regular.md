---
name: 'Compact tests in regular strategically $k$-Menger spaces'
kind: general
concerns:
  properties: [regular, strategically-k-menger, compact, full-transversal-dichotomy, partial-transversal-dichotomy]
status: lean
lean: TopologyByExample.Alpha.Transversal.strategic_regular
---
## Statement

In a [regular](../properties/regular.md)
[strategically $k$-Menger](../properties/strategically-k-menger.md) space,
compact subspaces [cover convergence on countable sets](transversal-full-subspaces.md).

## Proof

The game implies the [$k$-Menger property](strategically-k-menger-implies-k-menger.md),
hence the [$k$-Lindelöf property](k-menger-implies-k-lindelof.md)
and [Lindelöfness](k-lindelof-implies-lindelof.md). A regular Lindelöf
space is [paracompact](regular-lindelof-implies-paracompact.md), hence
[countably paracompact](paracompact-implies-countably-paracompact.md). The
[countably paracompact case](transversal-compact-subspaces.md) applies. $\blacksquare$
