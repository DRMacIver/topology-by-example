---
name: Paths cannot leave an inserted sine interval
kind: general
status: lean
lean: TopologyByExample.SineInsertion.projection_eq_of_joined
references:
  - {source: nadler-continuum-theory, locator: "2.27, pp. 28–30 (sine-insertion method)"}
---
## Statement

In the [radial sine resolution](sine-resolution-atomicity.md) $R_p(X)$,
every path starting in the inserted interval $\pi^{-1}(p)$ stays in
that interval.

## Proof

Compose the path with $(x,t)\mapsto(d(x,p),t)$.
This gives a plane path whose first coordinate is nonnegative and whose
second coordinate, whenever the first is positive, is the sine of its
reciprocal. Suppose its first coordinate is zero at some time and positive
at a nearby time. The intermediate value theorem makes that coordinate
take every sufficiently small positive value between them. The second
coordinate must consequently take both $-1$ and $1$ arbitrarily close
to the zero-coordinate time, contradicting continuity there.
The zero set of the first coordinate is therefore open as well as closed
in the parameter interval. It contains the initial time, so it is the
whole interval. $\blacksquare$
