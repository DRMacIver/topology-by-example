---
name: Two disjoint closed colour classes cannot be separated
status: lean
lean: TopologyByExample.SpreadClosure.Ranked.not_normal
order: 1
---
## Statement

The space is not normal. In fact every open neighbourhood of one
colour class contains all but finitely many uncoloured points.

## Proof

Each $H_i$ is closed. At a point outside it, a principal
ultrafilter contains its complement. A nonprincipal assigned
ultrafilter outside $H_i$ contains the range of a sequence meeting
$H_i$ only finitely. Removing those finitely many points leaves a
member of the ultrafilter, since the ground space is Hausdorff and
the ultrafilter converges to a point outside $H_i$.

Now let $U$ be open with $H_i\subseteq U$. If $D\setminus U$
were infinite, an injective sequence in it would be allowed for
colour $i$. Its witness belongs to $U$ and is an accumulation point
of the sequence in the final topology, a contradiction.

Thus any neighbourhoods of $H_0$ and $H_1$ meet in a cofinite
subset of the [infinite set $D$](isolated.md). $\blacksquare$
