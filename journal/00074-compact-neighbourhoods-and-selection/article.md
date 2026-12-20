Suppose you can ask for a point near $x$. Each time you name a
neighbourhood of $x$, someone else picks a point in it. You see all
the points picked so far. Can you force the list of replies to meet
every open neighbourhood of a compact set you chose at the outset?

If $x$ has a compact neighbourhood the answer is easy. Choose that
neighbourhood as the target and keep asking for points in it. There
is another way to win. At a first countable point, play through a
countable neighbourhood base and take $\{x\}$ as the target.

### When does a winning strategy give a compact neighbourhood?

A $k$-cover consists of proper open sets and puts every compact set
inside some one member. In a **$k$-Menger space** one can select
finitely many members from each of a sequence of $k$-covers to
obtain a $k$-cover. In such a space you can win at $x$ exactly when $x$ has
a compact neighbourhood. In fact the argument works with any filter in place of
the neighbourhoods of $x$.

The difficulty is that a strategy might make uncountably many
different requests, while the selection principle only deals with
sequences. Suppose the filter has no compact member.
We can then find a countable supply of possible replies that preserves
this feature even for finite intersections of requests. Restrict the
opponent to that supply. Now we can list all the requests and take
successive intersections. The winning condition forces those
intersections, traced on the supply, eventually into every neighbourhood
of the target. The selection principle then puts one of them inside
a compact set.

### What does the player need to remember?

If this local strategy exists at every point, $k$-Menger selection
already gives a countable family of compact sets containing every
compact set in some member. Play these targets in order. Each time
a $k$-cover arrives, we need only choose one member containing the
current target. The round number and the current cover suffice.

The **cross fan** shows how much the local assumption does. Its
isolated points form a grid with countably many rows and uncountably
many columns. The grid points of any compact set
lie in the union of finitely many rows and finitely many columns. A player who remembers earlier
covers can discover the pieces still needed during play and win
with one choice each time. A player who sees just the round number
and the current cover cannot win that way.
