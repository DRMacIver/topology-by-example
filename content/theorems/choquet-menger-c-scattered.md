---
name: Strong Choquet and Menger spaces via compact pieces
kind: general
concerns:
  properties: [regular, strongly-choquet, menger, lindelof]
status: lean
lean: TopologyByExample.choquet_menger_iff
---
## Statement

A [regular](../properties/regular.md) space $X$ is both
[strongly Choquet](../properties/strongly-choquet.md) and
[Menger](../properties/menger.md) if and only if it is
[Lindelöf](../properties/lindelof.md) and $C$-scattered.
Here $C$-scattered means that each nonempty closed subset has a
nonempty relatively open part with compact closure.

## Proof

In both directions $X$ is Lindelöf, since the
[Menger property implies this](menger-implies-lindelof.md). Hence
$X$ is [paracompact](regular-lindelof-implies-paracompact.md).

*Necessity.* Suppose $X$ is strongly Choquet and Menger. In a nonempty closed
set take a [nonempty relatively open part](choquet-relative-selection-region.md)
$B$ such that each open cover of $X$ has a finite subfamily whose
union has closure containing $B$. That closure contains
$\overline B$ too. The [paracompactness criterion](paracompact-compact-finite-closures.md)
makes $\overline B$ compact.

*Sufficiency.* The compact closures give a
[strong Choquet strategy](regular-countably-compact-pieces-strongly-choquet.md).
They also allow the second player to cover each such part in a
single Menger inning. As locally finite refinements are point-finite,
the [strategy theorem for relative pieces](cover-strategies-from-relative-pieces.md)
gives a winning Menger strategy. This
[implies the Menger property](strategically-menger-implies-menger.md).
$\blacksquare$
