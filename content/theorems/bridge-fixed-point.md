---
name: Fixed points on two spaces joined by an interval
kind: general
status: lean
lean: TopologyByExample.PilotBridge.fixedPointProperty_iff
concerns:
  properties: [fixed-point-property]
---
## Statement

Given $a\in X$ and $b\in Y$, form a space from the disjoint sum of $X$,
$[0,1]$ and $Y$ by identifying $0$ with $a$ and $1$ with $b$. Give it the
quotient topology. It has the [fixed-point property](../properties/fixed-point-property.md)
if and only if both $X$ and $Y$ have that property.

## Proof

*Joining two pointed spaces.* Suppose $P$ and $Q$ have the fixed-point
property and identify a point of each to form a single point $p$ of
their wedge $W$. Each summand is a retract of $W$ by collapsing the other
to $p$. Let $f$ be a continuous self-map of $W$. Choose the names of the
summands so that $f(p)\in P$. Restrict $f$ to $P$ and compose with the
retraction onto $P$. The resulting self-map has a fixed point $x$. If
$x\ne p$, the retraction takes only $x$ to $x$, and hence $f(x)=x$.
If $x=p$, then $f(p)=p$ since $f(p)\in P$.

*Joining by an interval.* The interval has the fixed-point property by
the intermediate value theorem. Apply the wedge argument first to $X$
and the interval at $0$, then to the resulting space and $Y$ at $1$.

*Passing to the ends.* Conversely, each end is a retract of the joined
space. For a retraction $r\colon Z\to X$ and any continuous self-map $g$
of $X$, a fixed point of $g\circ r$ viewed as a self-map of $Z$ lies
in $X$ and is fixed by $g$. This gives the property for each end.
$\blacksquare$
