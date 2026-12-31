---
name: The colour classes are closed and cannot be separated
status: lean
lean: TopologyByExample.SpreadClosure.Ranked.closed_colours
order: 1
---
## Statement

The colour classes $H_i$ are closed and pairwise disjoint. Every open
neighbourhood of any one of them contains all but finitely many
uncoloured points. The space is not
[normal](../../../properties/normal.md).

## Proof

The classes are disjoint, as each point has at most one colour. Each $H_i$ is closed. At a point outside it, a principal
ultrafilter contains its complement. A nonprincipal assigned
ultrafilter outside $H_i$ contains the range of a sequence meeting
$H_i$ only finitely. Removing those finitely many points leaves a
member of the ultrafilter, since the ground space is Hausdorff and
the ultrafilter converges to a point outside $H_i$.

Now let $U$ be open with $H_i\subseteq U$. If $D\setminus U$
were infinite, an injective sequence in it would be allowed for
colour $i$. Its witness belongs to $U$ and is an accumulation point
of the sequence in the final topology, a contradiction.

Thus any open neighbourhoods of $H_0$ and $H_1$ both contain all but
finitely many points of the [infinite set $D$](isolated.md), so they
meet. $\blacksquare$
