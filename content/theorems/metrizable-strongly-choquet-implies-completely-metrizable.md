---
name: 'Complete metrizability from the strong Choquet game'
kind: implication
hypotheses: [metrizable, strongly-choquet]
conclusion: completely-metrizable
status: lean
lean: TopologyByExample.StronglyChoquetSpace.completeMetric
cross_ids:
  pi-base: [T000132]
---
## Statement

Every metrizable strongly Choquet space is completely metrizable.

## Proof

Fix a metric and a winning strategy. We assign to each $x$ a play
of the game. At each round the marked neighbourhood assigned to $x$
will contain $x$ and have diameter at most $2/(n+1)$. The assignment
of the first $n$ moves is locally finite in the sense that each point
has a neighbourhood on which only finitely many histories occur.

For each history let $D$ be the closure of the set of points assigned
that history. Maintain the condition that $D$ lies in the interior of
the latest response, using the whole space at the start. For each
$y\in D$ let the next marked neighbourhood be the ball about $y$ of
radius $1/(n+1)$ intersected with that interior. The interiors of the
strategy’s responses to these moves cover $D$. Add the complement of
$D$, take a locally finite open refinement and shrink to a locally
finite closed cover. For points assigned this history, choose a closed
member containing the point and assign the corresponding move.
The union of all closed members assigned a particular move is closed
by local finiteness, so the required closure condition persists.
Local finiteness of histories also persists, since near any point one
needs to consider only finitely many previous histories.

For each $n$ cover the space by neighbourhoods on which only finitely
many histories of length $n+1$ occur. An ultrafilter containing a member
of each cover selects one history at each level. The histories agree
on overlaps since they are selected by the same ultrafilter. They give
a legal play, so the marked neighbourhoods have a common point. Each
of these neighbourhoods belongs to the ultrafilter and their diameters
tend to zero. Thus the ultrafilter converges.

This sequence of covers gives Čech completeness. Consequently the space
is a $G_\delta$ in its metric completion and is completely metrizable.
$\blacksquare$
