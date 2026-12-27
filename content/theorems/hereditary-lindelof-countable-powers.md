---
name: Hereditary Lindelöfness passes from finite to countable powers
kind: general
concerns:
  properties: [hereditarily-lindelof]
status: lean
lean: TopologyByExample.PowerRows.hereditary_countable
---
## Statement

If all finite powers of $X$ are
[hereditarily Lindelöf](../properties/hereditarily-lindelof.md), so is
$X^A$ for each countable set $A$.

## Proof

Represent an open cover of a subspace of $X^A$ by open sets of the
product. For a finite $F\subseteq A$, let $\pi_F$ denote the projection
onto $X^F$. Consider all open $V\subseteq X^F$ for which $\pi_F^{-1}(V)$
lies in one of the given open sets. Their union is Lindelöf, so take
countably many with the same union. Retain a cover member for each
corresponding cylinder.

There are only countably many finite $F$. The retained sets cover the
subspace, since each of its points belongs to a basic cylinder inside
a member of the original cover. $\blacksquare$
