---
value: true
status: lean
lean: TopologyByExample.Zigzag.simply
---
Start with the same chain on the circle alone, with squaring
as attaching map. It is path connected. Each edge point can
be joined to either endpoint by a path constant up to its last
instant, and each vertex circle is path connected.

Adjoin a pair of poles to every copy, extending the attaching map
by fixing the poles. Omitting one type of pole throughout gives
an open set. The two such sets intersect in the old chain, and
each retracts by deformation onto the chain consisting of the
remaining pole in every copy. Indeed every point specialises
to the remaining pole of its copy, so perform the retraction
at the last instant.

This last chain is the incidence space of the integer line.
To contract it, clamp to $[-n,n]$ by collapsing the two tails
onto the boundary vertices, leaving edges strictly between the
bounds unchanged. Pass from the clamp at $n+1$ to the clamp at
$n$ by sending each moving tail first onto the intervening edge
and then onto its inner endpoint. The intermediate map is continuous
by incidence and specialises pointwise to both clamps, so it
can occupy the open time interval between them. Put the clamp
at $n$ at time $1/(n+1)$ and start with the identity at zero.
Every point has a neighbourhood fixed throughout some initial
time interval, giving continuity there.

Van Kampen now gives simple connectedness. Applying the same
argument to the second pair of poles gives the result. $\blacksquare$
