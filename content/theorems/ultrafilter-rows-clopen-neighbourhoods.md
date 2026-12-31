---
name: Countable clopen neighbourhoods for well-founded rows
kind: general
concerns: {properties: [zero-dimensional, locally-countable, submetrizable]}
status: lean
lean: TopologyByExample.UltrafilterRows.clopen
---
## Statement

Consider a [space defined by ultrafilter limits of rows](ultrafilter-rows.md),
for the ultrafilter $p$ given there, in which $Y$ is a metric space.
Write $y\prec x$ if $y\ne x$ and $y$ occurs in the array at $x$.
Suppose this relation is *well-founded*: every nonempty subset of $X$
has a member $x$ with no $y\prec x$ in the subset.
Then every open neighbourhood of $x$ contains a countable clopen
neighbourhood of $x$ with compact image under $e$.

## Proof

Proceed by well-founded induction. Given an open $U\ni x$, for each
entry $y\in U\setminus\{x\}$ choose a countable open neighbourhood
inside $U$ with compact image in the ball about $e(x)$ of radius
$2d(e(x),e(y))$. This is possible by induction and continuity of $e$.

Adjoin $x$ to the union of these neighbourhoods. The resulting
countable set $V$ is open, since at $x$ it contains all the entries
that were in $U$. Its image is compact. In any open cover, a member
containing $e(x)$ covers all but finitely many of the compact
pieces, by convergence of the arrays. The remaining pieces each
need only finitely many members. So $e[V]$ is closed in $Y$. Since $e$ is
injective and continuous, $V=e^{-1}[e[V]]$ is closed. $\blacksquare$
