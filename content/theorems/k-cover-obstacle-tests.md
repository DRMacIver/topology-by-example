---
name: Closed tests for finite lists of compact sets
kind: general
concerns:
  properties: [t2, strategically-k-menger, compact]
status: lean
lean: TopologyByExample.CoverGames.Hausdorff.obstacle_tests
---
## Statement

Let $X$ be a [Hausdorff](../properties/t2.md)
[strategically $k$-Menger](../properties/strategically-k-menger.md) space,
and let $\mathcal A$ be a countable family of compact subsets of $X$.
There are countably many tests $D_h$, each given by a closed set
$D_h(n)\subseteq X^n$ of passing tuples for each $n\geq 0$, with the
following properties.

* Passing a test is preserved by deleting, repeating or reordering entries.
* If every initial segment of a sequence passes the same test, some
  compact set contains the whole sequence.
* Each compact set $K$ has a test $D_h$ such that every finite list of
  members of $\mathcal A$ meeting $K$ admits a passing tuple, with one
  entry in each listed set.

## Proof

For compact $X$ accept every tuple. Otherwise fix a winning strategy
for finite selections. We first give one test for every finite history
of the game, then retain just countably many histories.

*The test at a history.* For each possible next $k$-cover, look at
the finite family chosen by the strategy. Require that the entries of
the tuple all lie in the closure of a single member of this family.
For a fixed cover this gives a finite union of closed powers. Intersect
over all covers. The resulting condition is closed at every length and
is preserved by the indicated changes of entries.

Suppose a sequence has range $S$ contained in no compact set. The open
sets whose closures miss at least one point of $S$ form a $k$-cover.
Indeed, given a compact set $L$, separate it by disjoint open sets
from a point of $S\setminus L$. In the response to this cover, choose
one such missed point for each selected set. Any initial segment
containing these finitely many points fails the test. An empty response
already makes every tuple fail.

*Retaining histories.* Start with the empty history. At each retained
history consider every finite list $A_1,\ldots,A_n$ from $\mathcal A$
whose product contains no passing tuple. The open sets of tuples
failing the requirement for individual next moves cover this compact
product. Retain the extensions of the history by the finitely many
moves in a subcover. Iterating through all finite lengths gives only
countably many histories.

For each compact $K$ some retained history has the property that
every retained next move elicits a response containing a member that
covers $K$. Otherwise by following a bad extension at each step we
would defeat the strategy. At this history a list of sets each meeting
$K$ must admit a passing tuple. Indeed, a tuple chosen from the
intersections with $K$ meets the requirement for every retained next
move, so the product could not have been covered by the corresponding
failure sets. $\blacksquare$
