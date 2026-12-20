---
name: Single selections covering a compact set smaller than the continuum
kind: general
concerns:
  properties: [compact, cardinality-less-than-c, rothberger]
status: lean
lean: TopologyByExample.CoverGames.select_small_compact
---
## Statement

Suppose $K$ is a [compact](../properties/compact.md) subset of $X$ of
[cardinality less than the continuum](../properties/cardinality-less-than-c.md).
For any sequence of nonempty open covers of $X$, one can choose a
member of each so that the chosen sets cover $K$.

## Proof

Call a set $F\subseteq K$ bad if some sequence of nonempty open
covers of $X$ admits no such choices covering $F$. We show that a
bad set closed in $K$ contains two disjoint bad sets closed in $K$.

Suppose otherwise and fix a sequence $(\mathcal U_n)_{n\ge 0}$
witnessing that $F$ is bad. Whenever we make choices for a finite
initial segment, the part of $F$ they miss is bad, as otherwise
choices on the remaining tail could finish covering $F$.

Every bad $G\subseteq F$ closed in $K$ must resist this same
sequence. Indeed, if choices covered $G$, some finite initial
segment would already cover it by compactness. The part of $F$
missed by that segment would be closed in $K$, bad and disjoint
from $G$, contrary to assumption.

Finitely many members of $\mathcal U_0$ cover $F$. Remove them
one at a time. Each removal leaves a bad set by considering the
tail after the first cover. Since this set is still closed in $K$,
the original sequence again witnesses that it is bad. This makes
the empty set bad, which is impossible.

If $K$ were bad, repeating this splitting would give a binary tree
of nonempty sets closed in $K$, nested along branches and disjoint
at each split. Compactness supplies a point in the intersection along
each branch, and distinct branches give distinct points. This would
give at least continuum many points in $K$. $\blacksquare$
