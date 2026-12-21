---
value: true
status: lean
lean: TopologyByExample.Zigzag.coherent
---
Call each individual circle or singleton pole in a copy a piece.
If an ultrafilter converges to $x$, some neighbourhood of $x$ meets
only finitely many pieces. The ultrafilter therefore contains a
piece $P$ and has a limit $y$ in $P$ by compactness.

This $y$ specialises to every limit $z$ of the ultrafilter.
Indeed, given an open neighbourhood of $z$, shrink it to a
neighbourhood whose trace on $P$ is closed in $P$. At a pole
use its least neighbourhood. At a circle point take a small closed
arc, extending it [across incident edges](first-countable.md) at a
vertex. The traces are closed since squaring is continuous.
The closed trace belongs to the ultrafilter, so it contains $y$.

An ultrafilter containing the intersection of two compact saturated
sets has a limit in each. By saturation $y$ lies in both, which
proves compactness of the intersection. $\blacksquare$
