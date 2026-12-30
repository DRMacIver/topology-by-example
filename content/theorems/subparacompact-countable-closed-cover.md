---
name: Countable closed covers by subparacompact spaces
kind: general
concerns: {properties: [subparacompact]}
status: lean
lean: TopologyByExample.ClosedRefinements.countable_closed_cover
---
## Statement

If $X$ has a countable cover by closed
[subparacompact](../properties/subparacompact.md) subspaces, then $X$
is subparacompact. No separation assumption is needed.

## Proof

Fix an open cover $\mathcal U$ of $X$ and a closed member $C$ of the
given countable cover. On $C$ choose a sequence of open refinements
of the trace of $\mathcal U$ attaining order one at each point of $C$.

At each stage, for each relative member $V$ choose one ambient open
set with trace $V$. Intersect it with some $U\in\mathcal U$ whose
trace contains $V$. This preserves the trace and ensures subordination.
Add the sets $U\setminus C$ for all $U\in\mathcal U$ to cover the
remaining points. These sets are open because $C$ is closed and do
not change the order at any point of $C$.

Enumerate all the resulting refinements over all pieces and stages.
Each point belongs to some piece and hence has order one at some
stage of this sequence. $\blacksquare$
