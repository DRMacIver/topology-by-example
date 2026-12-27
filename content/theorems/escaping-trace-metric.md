---
name: 'Complete developments from complete metrics'
kind: general
concerns:
  properties: [completely-metrizable, developable]
status: lean
lean: TopologyByExample.EscapingTraces.completely_metrizable
---
## Statement

Every [completely metrizable](../properties/completely-metrizable.md)
space has a [complete development](escaping-trace-ultrafilter.md).

## Proof

For a compatible complete metric, use at level $n$ all open
balls of radius $1/(n+1)$. Two points of such a ball have distance
less than $2/(n+1)$, so the stars form neighbourhood bases.
For a decreasing sequence of nonempty closed sets $C_n$ each
inside one of the corresponding balls, take $x_n\in C_n$.
The same distance estimate makes $(x_n)$ Cauchy. Its limit belongs
to every $C_n$ since the sequence is eventually in each one. $\blacksquare$
