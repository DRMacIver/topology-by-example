---
name: Countable differences give simultaneous closure in every subspace
kind: general
concerns: {properties: [hereditarily-separable, countable-extent]}
status: lean
lean: TopologyByExample.UltrafilterRows.AlmostClosure.common_subspaces
---
## Statement

Suppose the [closure differences](countable-closure-difference.md) $D(A)$
of $e:X\to Y$ are countable. For every $S\subseteq X$ the induced
map $S\to e[S]$ satisfies the [common closure condition](common-closure-countable-intersections.md).
No base or separation assumptions are needed for this part.

## Proof

Restricting the domain to $S$ intersects the difference for each
$A\subseteq S$ with $S$. Restricting the target to $e[S]$ leaves
this difference unchanged.

If countably many sets $A_n\subseteq S$ have uncountably many
common limits in $e[S]$, one of those limits lies outside
$\bigcup_n e[D(A_n)]$. Any preimage of it in $S$ belongs to
every relative closure of $A_n$. $\blacksquare$
