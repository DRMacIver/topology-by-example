---
name: 'Realcompactness from normality and submetacompactness'
kind: implication
hypotheses: [normal-hausdorff, submetacompact, below-measurable]
conclusion: realcompact
status: lean
lean: TopologyByExample.PiReal4.real_of_submeta
cross_ids:
  pi-base: [T000382]
---
## Statement

Every normal Hausdorff submetacompact space of cardinality below
every measurable cardinal is realcompact.

## Proof

Let $e$ be the evaluation embedding in the product of real lines,
with one coordinate for each continuous real function. Suppose
$p\in\overline{e(X)}\setminus e(X)$. Call $A\subseteq X$ near
if $p\in\overline{e(A)}$.

In every countable cover of $X$ some member is near. Otherwise choose,
for each member, a continuous function on the product taking the value
zero at $p$ and one on the closure of that member's image. Together
they give a map to a countable product of real lines, a metrizable
space. The distance of the image from the zero vector is positive on
$e(X)$ and tends to zero at $p$. Its reciprocal on $X$ is continuous,
so has a finite limit at $p$ given by the corresponding coordinate.
This is impossible.

Cover $X$ by open sets that are not near, using Hausdorff separation
in the product. Take a sequence of open refinements witnessing
submetacompactness. The sets where a given refinement has multiplicity
at most $k$ are closed, since membership in any $k+1$ sets persists
on an open neighbourhood. These sets form a countable cover as the
refinement and $k$ vary. Fix a refinement for which one such set is
near and choose the least such $k$. This is positive. Intersect that
closed set with the inverse image of a closed neighbourhood of $p$
missing the closure of the image of the preceding level. The result
$H$ is closed and still near, and the multiplicity is exactly $k$ on $H$.

An ultrafilter on $H$ whose image converges to $p$ gives limits to all
continuous real functions on $H$, by the Tietze extension theorem.
The family of refinement members containing a point of $H$ varies
locally constantly, since the multiplicity is fixed and finite.
Its possible values, given the discrete topology, form a realcompact
space. Indeed, their cardinality is bounded by that of the double
power set of $X$, still below every measurable cardinal. Thus the
image ultrafilter on these values converges and is principal.
Consequently some refinement member is near, contrary to the original
cover.
$\blacksquare$
