---
name: Lindelöf modifications of compact $\Delta$-spaces and $\sigma$-discrete spaces
kind: general
concerns:
  properties: [compact, delta-set-space, sigma-discrete, lindelof-gdelta-modification]
status: lean
lean: TopologyByExample.CompactRefinements.modification
---
## Statement

Every [compact](../properties/compact.md) space which is either a
[$\Delta$-space](../properties/delta-set-space.md) or
[$\sigma$-discrete](../properties/sigma-discrete.md)
has a [Lindelöf $G_\delta$ modification](../properties/lindelof-gdelta-modification.md).

## Proof

Suppose a [cover by $G_\delta$ sets](lindelof-gdelta-modification-covers.md)
has no countable subcover. Take the family of closed sets which
are not covered by any countable subfamily of this cover.
The whole space belongs to this family and the empty set does not.

For each such closed set $C$ and each point $x$, choose a cover
member $G=\bigcap_n U_n$ containing $x$, where the $U_n$ are open.
If every $C\setminus U_n$ were covered by a countable subfamily,
these subfamilies together with $G$ would cover $C$.
Thus some $C\setminus U_n$ belongs to our family of closed sets
and misses $x$. This contradicts the
[closed refinement theorem](compact-discrete-covers-closed-refinements.md).
$\blacksquare$
