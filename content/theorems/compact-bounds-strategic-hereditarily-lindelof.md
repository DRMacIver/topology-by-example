---
name: Compact bounds in hereditarily Lindelöf spaces with a $k$-Menger strategy
kind: general
concerns:
  properties: [hereditarily-lindelof, strategically-k-menger]
status: lean
lean: TopologyByExample.CoverGames.StrategicBounds.of_hereditarilyLindelof
---
## Statement

Let $X$ be [hereditarily Lindelöf](../properties/hereditarily-lindelof.md)
and [strategically $k$-Menger](../properties/strategically-k-menger.md).
If every open cover of $X$ has a finite subfamily covering $B\subseteq X$,
then some compact subset of $X$ contains $B$.

## Proof

For any sequence in $B$, each subsequence has a further
[subsequence converging in $X$](hereditarily-lindelof-relative-subsequence.md).
Its range together with its limit is compact. Thus the
[compact bound for sequences](compact-bounds-strategic-sequences.md)
applies to the original sequence.

Now use the [same $k$-subcover argument as in the σ-compact case](compact-bounds-strategic-sigma-compact.md).
If no compact set contained $B$, a countable $k$-cover by sets missing
points of $B$ would give a sequence in $B$ with no compact bound.
$\blacksquare$
