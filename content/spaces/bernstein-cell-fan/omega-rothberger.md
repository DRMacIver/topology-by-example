---
value: true
status: lean
lean: TopologyByExample.BernsteinCellFan.omegaRothberger
---
Given a sequence of ω-covers, we can make one selection from each
so that every point is in all but finitely many of the selections.

Use the cells and $\{p\}$ as pieces, designating $t$ in each cell and
$p$ in its singleton. If an open set $U$ contains the designated point
of a piece, the part left outside $U$ is covered by countably many
smaller pieces. For a cell take the [countably many missed leaves](t2.md)
as singletons and, for each of the finitely many tags of missed markers,
take the block consisting of $a_d$ and all markers of that tag $d$.
Designate $a_d$ in its block and the sole point of each singleton.
Outside any neighbourhood of its designated point each smaller piece
has at most finitely many points.

For each ordered pair $U,W$ of previous selections, allowing repetitions,
make a countable list.

* Include all the original designated points.
* For each of these in $U$, include the designated points of the
  corresponding smaller pieces.
* Whenever such a second point belongs to $W$, include the points of
  its smaller piece outside $W$.

In round $n$ choose one member of the ω-cover containing the first $n$
entries of each list so far, taking all entries of any shorter list.
Only a finite set is prescribed. Each listed point is eventually
covered at every round.

Suppose $x$ is missed infinitely often. Some selection $U$ misses $x$
but contains the designated point of its piece. Fix a smaller piece
covering $x$ in the remainder. Its designated point is now listed,
so some selection $W$ contains this point but misses $x$. Then $x$
itself is listed, a contradiction. Every finite set is therefore
contained in all sufficiently late selections. $\blacksquare$
