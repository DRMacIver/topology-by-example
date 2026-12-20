In the Menger game, ONE presents an open cover at each inning. TWO chooses
finitely many of its members and wins if the choices made over all innings
cover the space. How far back does TWO have to look to make the next
choice?

Steven Clontz and Alan Dow asked whether every winning strategy can be
replaced by a [2-Markov strategy](../../content/properties/2-markov-menger.md).
That strategy sees the inning number, the current cover and the one
immediately preceding it. On the
[Fortissimo space of size $\aleph_1$](../../content/spaces/fortissimo-aleph-one/index.md)
this is enough. On its [square](../../content/spaces/fortissimo-square/index.md) it fails.

The surprise is what happens when we keep the allowance of two covers
and change which two they are. Before play, assign to every inning $i$
an infinite sequence of appointments, one for each $j=0,1,\ldots$.
Make the sequences disjoint, with the $j$th appointment for $i$ falling
at inning $\langle i,j\rangle\ge i$. At that appointment, TWO may see
the current cover and the cover from inning $i$. There is no other
record of the play. With this schedule TWO wins on every finite power
and can take just **one** open set per inning.

## What can an old cover tell you?

The space consists of the countable ordinals, all isolated, and a point
$\infty$ whose neighbourhoods omit at most countably many ordinals.
In a finite power we can associate to each cover a countable ordinal
$a$ with a useful property. For each tuple $y$, some member of the cover
contains every tuple obtained from $y$ by replacing any of its $\infty$
entries with ordinals at least $a$.

The cover from inning $i$ supplies such a threshold $a_i$. It gives us
a countable list of tuples, allowing repetitions, using only $\infty$ and ordinals below
$a_i$. At appointment $\langle i,j\rangle$ take the $j$th tuple from
this list. Use the **current** cover to include all its replacements
above or at the **current** threshold.

Why does this catch a particular tuple $x$? Among the thresholds that
occur, pick one which reveals as many ordinal entries of $x$ as possible.
They are revealed when they fall below the threshold. There are only
finitely many entries, so this maximum is attained even if the thresholds
themselves have no maximum. Replace all unrevealed entries by $\infty$.
The resulting tuple is on the list for that inning. At its appointment,
every erased ordinal is still large enough to be put back. So $x$ is
covered. Finding the best threshold is part of the proof that the rule
wins. The player never needs to know which one it was.

## When every cover eventually disappears

Suppose instead that a schedule, again fixed before play, eventually
denies access to each individual cover. It can allow arbitrarily many
covers at once. By grouping the innings into finite blocks we show that
any finite-choice win of this kind reduces to a 2-Markov win. On the
square, alternating two sorts of partitions defeats the resulting
2-Markov strategy.

Even the single factor has a further restriction. If the number of
choices in each inning has a finite bound prescribed in advance, a
winning strategy on a schedule that eventually forgets each cover
forces **any $T_1$ space to be countable**. So the 2-Markov win on one
factor must sometimes make arbitrarily large finite selections in a
fixed inning.

In two further games the targets are all finite subsets, or all
compact subsets. ONE must offer a family of proper open sets putting
each target inside some member. TWO must achieve that same condition
with the selected sets. The appointment schedule still works on every
finite power. In either game, a win on a single factor transfers to
finite powers with exactly the same permitted information. On the
square this would give an ordinary Menger win with that same information.
So the last-two strategy fails in these games even on the single factor.
