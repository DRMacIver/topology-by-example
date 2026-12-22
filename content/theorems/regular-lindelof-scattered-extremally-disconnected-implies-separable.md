---
name: Regular Lindelöf scattered extremally disconnected spaces are separable
kind: implication
hypotheses: [regular, lindelof, scattered, extremally-disconnected]
conclusion: separable
status: lean
lean: TopologyByExample.ScatteredED.separable
---
## Statement

Every [regular](../properties/regular.md) [Lindelöf](../properties/lindelof.md)
[scattered](../properties/scattered.md)
[extremally disconnected](../properties/extremally-disconnected.md) space
is [separable](../properties/separable.md).

## Proof

Call $x$ a condensation point of $A$ if every neighbourhood of $x$ meets
$A$ in uncountably many points. Every uncountable set in a Lindelöf space
has a condensation point. Otherwise the space would have a countable
open cover whose members each meet that set in at most countably many points.

Let $I$ be the set of isolated points. It is dense by scatteredness.
If $I$ were uncountable, its condensation points would form a nonempty
set with a relatively isolated point $x$. By regularity choose a closed
neighbourhood $K$ of $x$ containing no other condensation point of $I$.

Split $K\cap I$ into two disjoint uncountable sets. Each has a condensation
point, necessarily in $K$ and hence equal to $x$. But these sets are open
and disjoint, so their closures are disjoint by extremal disconnectedness.
This contradiction proves that $I$ is countable. $\blacksquare$
