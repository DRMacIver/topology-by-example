---
name: Recovering the original space and the closure of the marks
kind: general
concerns:
  properties: [sequential, unique-sequential-limits, gdelta-points]
status: lean
lean: TopologyByExample.MarkedCoarsening.homeomorphic_iff
---
## Statement

Let $X,Y$ be uncountable [sequential](../properties/sequential.md)
spaces with [unique sequential limits](../properties/unique-sequential-limits.md)
and [$G_\delta$ points](../properties/gdelta-points.md). For $A\subseteq X$, retain the old open sets missing
$A$ or having countable complement to form $X[A]$. Form $Y[B]$ in the
same way. The two coarsenings are homeomorphic if and only if an old
homeomorphism $X\to Y$ takes $\overline A$ onto $\overline B$.

## Proof

*Restoring a homeomorphism.* Apply the [continuous map
criterion](marked-coarsening-maps.md) in both directions to obtain old
continuity. A point of $\overline A$ has only cocountable open
neighbourhoods in $X[A]$, since each meets $A$. It cannot be a
$G_\delta$ point there, as a countable intersection of cocountable
sets is cocountable. Any other point remains a $G_\delta$ point by
removing $\overline A$ from its old witnessing neighbourhoods. The
same argument recovers $\overline B$, so the homeomorphism carries
one closure onto the other.

*Coarsening a homeomorphism.* Every old open set meeting $\overline A$
meets $A$, and likewise for $B$. A homeomorphism preserving the two
closures therefore matches the open sets subject to the cocountability
requirement. It preserves countability in both directions. $\blacksquare$
