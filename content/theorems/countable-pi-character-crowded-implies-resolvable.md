---
name: 'Crowded spaces of countable $\pi$-character are resolvable'
kind: implication
hypotheses: [countable-pi-character, ~has-isolated-point]
conclusion: resolvable
status: lean
lean: TopologyByExample.ResolvableSpace.of_countablePiCharacter
---
## Statement

Every space of [countable $\pi$-character](../properties/countable-pi-character.md)
with no [isolated points](../properties/has-isolated-point.md) is
[resolvable](../properties/resolvable.md).

## Proof

First consider a nonempty open set $U$ without isolated points. We will
find nonempty disjoint sets $A,B\subseteq U$ with the same closure.

If $U$ contains a nonempty finite open set, choose one minimal under
inclusion. It has at least two points, and every open set meeting it
contains it. Thus any two distinct singletons in it have the same closure.

Otherwise every nonempty open subset of $U$ is infinite. At each $x\in U$
take a countable local $\pi$-base $V(x,j)$, $j\in\mathbb N$, consisting
of subsets of $U$. This is possible by discarding members not contained
in $U$ and repeating members if necessary. Enumerate pairs $(i,j)$ of
natural numbers in order of increasing $i+j$, starting at index zero.
At index $k$ the pair $(i,j)$ satisfies $i\leq k$.

Start with an arbitrary $x_0\in U$. At stage $k$, for the pair $(i,j)$,
choose $x_{2k+1},x_{2k+2}$ in $V(x_i,j)$ distinct from one another and
from all points previously chosen. The set is infinite and $x_i$ has
already been chosen. The odd terms and the positive even terms form
disjoint sets $A,B$. Every neighbourhood of each $x_i$ meets both,
so their closures agree.

Finally, order all pairs of disjoint subsets with equal closures by
inclusion in both coordinates. A chain has an upper bound given by the
two unions, which remain disjoint and have equal closures. Take a
maximal pair by Zorn's lemma. If its common closure misses a nonempty
open set $U$, adjoining the two sets constructed inside $U$ enlarges the
pair, a contradiction. Thus both sets are dense. $\blacksquare$
