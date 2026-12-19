# A filter game on a k-Menger space

The two starting points are the compact bound for sequences in
NetworkHemicompact and the trace argument for W-spaces in WCompactCovers.
The following common generalisation is an informal argument before
formalisation.

Let $F$ be any filter on a $k$-Menger space. In each round one player
chooses a member of $F$ and the other a point in that member. Suppose
the first player can force the set of replies to meet every open
neighbourhood of a fixed compact set $K$. Then $F$ has a compact member.
Conversely a compact member suffices, by playing it throughout and using
that member as $K$.

Suppose no member of $F$ is contained in a compact set. Call such sets
unbounded. Each has a countable unbounded subset by thinning the
$k$-cover of complements of point closures. Starting with an empty set,
at each stage take all finite intersections of moves the strategy might
make after histories from the current countable set. For each intersection
adjoin one countable unbounded subset. The union $D$ over the natural
numbers is countable. Every finite intersection of moves after histories
from $D$ has unbounded trace on $D$, since those histories use only
finitely many points.

For each open neighbourhood $V$ of $K$, some move after a history in $D$
has trace contained in $V$. Otherwise the opponent could always reply
in $D$ outside $V$. Enumerate all the moves after histories in $D$. Their
successive finite intersections traced on $D$ are eventually contained in
every such $V$, contrary to the compact bound for sequences.

For a neighbourhood filter this identifies the points with compact
neighbourhoods. It includes the W-space strategy and a decreasing outer
base at a compact set through the point. Apply Lindelöfness to the
interiors of the compact neighbourhoods and take finite unions to obtain
hemicompactness. Compare the cross fan, where the strategic single-choice
property holds without a Markov win.

This note was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
