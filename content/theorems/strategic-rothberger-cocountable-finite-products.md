---
name: A Rothberger strategy for finite products with distinguished points
kind: general
status: lean
lean: TopologyByExample.CoverGames.winsWith_productSchedule
concerns:
  properties: [strategically-rothberger]
---
## Statement

Let $X=\prod_{i<d} X_i$, with $d$ finite. Suppose each $X_i$ has a
point $p_i$ all of whose open neighbourhoods have countable
complement. In the [Rothberger game](../properties/strategically-rothberger.md)
on $X$ the second player can win using the inning number $n$ and at
most $d+1$ covers, including the current one. Their indices are fixed
by $n$ and $d$ before play.

## Proof

More generally, aim to cover a slice with $h$ free coordinates, using
at most $h+1$ covers. With all coordinates fixed, simply cover the
specified point at every inning. Otherwise cover the point of the
slice with $p_i$ in each free coordinate at the first inning. Fix
a basic open box about it inside the selected member. Each point
of the slice outside the box has a free coordinate $i$ outside the
corresponding open neighbourhood of $p_i$. Fixing that coordinate
to such a value gives a smaller slice, with $h-1$ free coordinates.
There are at most countably many of them.

Fix the preceding choices and the listing of the smaller slices as
functions of the first cover and the given slice. Partition the later
innings in advance into countably many infinite subsequences. Use
the $j$th subsequence for the $j$th smaller slice, choosing arbitrarily
on unused subsequences. Consult the first cover to recover the slice,
then use the inductive strategy on this subsequence in its own inning
numbers. Its at most $h$ prescribed indices translate to indices in
the subsequence, giving the required bound. Starting with $h=d$
covers $X$.
$\blacksquare$
