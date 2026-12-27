---
name: 'Eventual finite selections imply polarized partitions'
kind: general
concerns:
  properties: [omega-menger]
status: lean
lean: TopologyByExample.PolarizedCovers.EventuallyCatches.polarized
---
## Statement

Suppose that for every sequence of
[$\omega$-covers](../properties/omega-menger.md) we can choose finitely
many members from each cover so that, for each finite $F\subseteq X$,
a selected member contains $F$ in every sufficiently late inning.
Then $X$ has the [polarized partition relation](polarized-omega-covers.md).

## Proof

The hypothesis already gives the $\omega$-Menger property. By the
[sufficient condition](polarized-omega-windows.md) we need only split
finite blocks.

Let $\mathcal U=\bigcup_i\mathcal M_i$ be an $\omega$-cover in finite
blocks. Each tail $\bigcup_{i\ge n}\mathcal M_i$ is an $\omega$-cover.
To catch a finite set using this tail, first add to it a point outside
each earlier member, then cover the enlarged set.

Apply the hypothesis to the sequence of tails. For the finitely many
choices from tail $n$, take a finite set $T_n$ of indices at least $n$
whose blocks contain all the choices. Pass to a subsequence with
pairwise disjoint sets $T_n$, each time starting beyond all previously
used indices. Take the union of the index sets at even positions
of this subsequence as one part of the split. Its complement includes
the index sets at odd positions. Each finite set is caught at every
sufficiently late position, so the blocks on each side together form
an $\omega$-cover. $\blacksquare$
