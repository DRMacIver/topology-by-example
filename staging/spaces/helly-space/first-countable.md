---
value: true
status: lean
lean: instance
references:
  - {source: steen-seebach-2e, locator: 'Example 107, item 2'}
---
Fix $f$ in Helly space $H$. A nondecreasing function has only countably
many discontinuities. Indeed, at each interior discontinuity its left and
right limits bound a nonempty open interval. The intervals for distinct
points are disjoint, and each contains a rational. Include both endpoints
of $I$, all the discontinuities of $f$, and the rational points of $I$ in
a countable set $D$.

The continuous restriction map $p:H\to I^D$ has singleton fibre over
$p(f)$. To see this, suppose $g$ agrees with $f$ on $D$. At each
$x\notin D$, take points of $D$ tending to $x$ from each side.
Monotonicity traps $g(x)$ between their values under $f$, which converge
to $f(x)$ by continuity.

For each open neighbourhood $U$ of $f$, the image $p(H\setminus U)$ is
compact by [compactness of $H$](compact.md) and hence closed in $I^D$.
Its complement contains $p(f)$ and pulls back into $U$. A countable
neighbourhood base in the countable product $I^D$ therefore pulls back
to a neighbourhood base at $f$. $\blacksquare$
