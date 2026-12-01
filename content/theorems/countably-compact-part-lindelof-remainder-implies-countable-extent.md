---
name: A countably compact part with Lindelöf remainder gives countable extent
kind: general
status: lean
lean: TopologyByExample.countableExtent_of_countablyCompact_of_lindelof_compl
concerns:
  properties: [countably-compact, lindelof, countable-extent]
---
## Statement

If $K$ is a countably compact subset of $X$ and $X\setminus K$ is Lindelöf,
then $X$ has countable extent.

## Proof

Let $D$ be closed and discrete in $X$. The intersection $D\cap K$ is finite:
an infinite intersection would have an accumulation point in $K$, which would
also be an accumulation point of $D$. The set $D\setminus K$ is closed and
discrete in the Lindelöf subspace $X\setminus K$, hence countable. Their union
$D$ is countable. $\blacksquare$
