---
name: 'Simple roots for constrained cycles'
order: 30
status: lean
lean: TopologyByExample.JonesGraph.Pattern.regular_near
---
## Statement

Fix a finite cyclic list of edges $i=0,\ldots,n$, each with a sign
and an incoming connector $g_i$, the horizontal map of a member of
$G$. For an [approximation](interpolation.md) $H$, a *cycle* is a
list of inputs $u_i$ with each edge traversed from $u_i$ to $h(u_i)$
or conversely according to its sign. The entry of edge $i$ must be
$g_i$ of the preceding exit, cyclically. Constrain $u_i$ to a closed
interval $K_i$ of common positive rational radius $r$ about a rational
centre. Require the centres of $K_i$ and $K_j$ to be more than $3r$
apart whenever $i\ne j$.

Given any finite set $P$ of marked inputs, one can make an arbitrarily
small change to $H$, frozen on $P$, so that each constrained cycle has
a simple root in the sense below and its inputs either all lie in $P$
or all lie outside $P$.

## Proof

*The root equation.* From the exit of edge $0$ follow the connectors
and remaining edges back to the entry of edge $0$. This is an increasing
$C^1$ diffeomorphism $B$. Put $L=B^{-1}$ if edge $0$ is forward and
$L=B$ otherwise. The root equation for $t=u_0$ is
\[
h(t)=L(t).
\]
A root is simple if $h'(t)\ne L'(t)$. Without the interval constraints
each root determines a cycle. More generally, any one input at a given
position determines a cycle uniquely if it exists, by invertibility.

The constrained solution relation is closed in the approximation and
the tuple of inputs. Compactness of $\prod_iK_i$ therefore makes absence
of solutions with a prescribed input at a given position an open
condition. Both $L$ and $L'$ vary continuously with the approximation
and the argument. For inverses this follows by bracketing the inverse
image between nearby fixed inputs, then using the reciprocal derivative
formula. Moreover a change of $h$ supported near $K_0$ and away from
every other $K_i$ leaves the values of $L$ and $L'$ at the first input
of any resulting constrained cycle as they were before. Indeed the
remaining itinerary and its derivative use $h$ and $h'$ only at inputs
in those other intervals.

*Cycles through marks.* Consider each position $j$ and each $t\in P$
in turn. If a constrained cycle with $u_j=t$ has an unmarked input
$u_k$, change $h$ slightly at $u_k$ by a bump supported away from
$P$ and all the other inputs. A cycle still passing through $t$ at
$j$ would have to keep both ends of edge $k$. Follow the unchanged
edges from $j$ in both directions up to $k$ to see this. The altered
value makes it impossible.

If all inputs are marked, preserve the cycle and make its root simple
by adding to $h$ a small multiple of $(x-u_0)\chi(x)$, where $\chi$
is one near $u_0$ and supported away from the other intervals and
other marks. Only the derivative on the left of the root equation
changes there. Each step can preserve the preceding conclusions.
Absence is open, and a fully marked simple cycle persists uniquely
through the specified mark under sufficiently small frozen changes.

*Remaining roots.* Choose a smooth bump $\chi$ equal to one on $K_0$
and supported away from the other intervals. Put
$\psi(x)=\chi(x)\prod_{p\in P}(x-p)$ and replace $h$ by
$h+\delta\psi$. This freezes the marks. At an unmarked first input
of a constrained cycle the root equation implies
$\delta=(L-h)/\psi$ with the functions on the right taken before
the change. A nonsimple root would make the derivative of this
quotient zero. By the one-dimensional Sard theorem on $\{\psi\ne0\}$
the critical values have measure zero. Choose $\delta$ arbitrarily
small outside them and small enough to retain all the earlier
conclusions. $\blacksquare$
