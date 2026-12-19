---
name: Compact targets in the neighbourhood game and hemicompactness
kind: general
concerns:
  properties: [k-menger, hemicompact, markov-k-rothberger, lindelof, weakly-locally-compact]
status: lean
lean: TopologyByExample.CoverGames.wins_iff_hemicompact
---
## Statement

Suppose that at each point $x$ of $X$ there is a compact set $K$ with
the following property. By asking for points in successive neighbourhoods
of $x$, each request allowed to depend on all previous replies, one can
force the replies to meet every open neighbourhood of $K$.

Then [hemicompactness](../properties/hemicompact.md) is equivalent to
each of the following eight conditions. One rule works for every
sequence of [$k$-covers](../properties/k-menger.md), selecting either
one member per cover or finitely many per cover so that the selected
sets form a $k$-cover. The choices may use the round number
and any one of four kinds of information about the covers, namely the
whole sequence, the history up to and including the current cover, the
last two covers including the current one, or the current cover alone.

## Proof

*From selection to hemicompactness.* Each condition implies the [$k$-Menger property](../properties/k-menger.md).
Thus the [filter game](compact-filter-game.md) applied at each $x$ gives
a compact neighbourhood of $x$. Also $X$ is
[Lindelöf](../properties/lindelof.md). Indeed, given an open cover
with no finite subcover, the finite unions of its members form a
$k$-cover. Applying $k$-Menger selection to this cover repeated gives
countably many unions covering $X$. Expanding them gives a countable
subcover of the original cover.

Take a countable subcover by the interiors of compact neighbourhoods.
The finite unions of the corresponding compact sets, including the empty union, are compact and
cofinal among compact subsets, by the finite subcover property. Thus
$X$ is hemicompact.

*From hemicompactness to selection.* Enumerate a countable cofinal family of
compact sets, allowing repetitions. At round $n$ choose a single member
of the current cover containing the $n$th compact set. This works under
every information rule. $\blacksquare$
