---
name: Closed and isolated points in spaces with indiscrete fibres
kind: general
concerns: {properties: [has-isolated-point, has-closed-point]}
status: lean
lean: TopologyByExample.IndiscreteFibres.endpoints
---
## Statement

Let $p:Y\to X$ exhibit $Y$ as a space with
[indiscrete fibres](indiscrete-fibres-prescribed-sizes.md).
Then $Y$ has an [isolated point](../properties/has-isolated-point.md)
exactly when some isolated point of $X$ has a singleton fibre.
It has a [closed point](../properties/has-closed-point.md)
exactly when some closed point of $X$ has a singleton fibre.

## Proof

Every open set in $Y$ is a union of whole fibres, and its image is
open. Thus an open singleton is a whole fibre and projects to an
open singleton. Conversely the inverse image of an open singleton
with singleton fibre is an open singleton. Apply the same argument
to closed sets for the second assertion. $\blacksquare$
