---
name: 'A discrete family test for countable covers'
kind: general
concerns:
  properties: [submetacompact]
status: lean
lean: TopologyByExample.SubmetaCover.of_discrete
---
## Statement

Let $X$ be [submetacompact](../properties/submetacompact.md). Call certain sets
*good*, with every subset of a good set good. Suppose that whenever a discrete
family of nonempty closed sets has each member contained in a good open set,
its union is covered by countably many good open sets. Then every closed set
covered by good open sets is covered by countably many good open sets.

The countable cover may use any good open sets.

## Proof

Let $F$ be closed. Cover $X$ by the good open sets together with $X\setminus F$.
Choose a sequence of open refinements witnessing submetacompactness. For one
such refinement $\mathcal V$, write $F_k$ for the points of $F$ lying in at
most $k$ members of $\mathcal V$. Each $F_k$ is closed, since membership in
any $k+1$ given open sets persists on a neighbourhood.

Induct on $k$ to cover $F_k$ by countably many good open sets. We start with
$F_0=\varnothing$. Remove the open union of the cover of $F_k$ from
$F_{k+1}$, leaving a closed set $H$. Each point of $H$ belongs to exactly
$k+1$ members of $\mathcal V$. Partition $H$ by which members these are.
Each piece is relatively open, by intersecting the $k+1$ members. Thus the
pieces are closed in $H$ and form a discrete family in $X$. Each lies in a
member of $\mathcal V$ meeting $F$, hence in a good open set. The hypothesis
covers $H$, completing the induction.

Every point of $F$ has finite multiplicity in some refinement. Combining
the countably many covers for all refinements and all $k$ gives the
claim. $\blacksquare$
