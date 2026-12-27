---
name: An open extension adds one homeomorphism orbit
kind: general
concerns: {properties: [finitely-many-orbits], operators: [open-extension]}
status: lean
lean: TopologyByExample.HomeoGroups.openExtension_orbit_count
---
## Statement

If $X$ has [finitely many homeomorphism orbits](../properties/finitely-many-orbits.md),
say $n$, then its [open extension](../operators/open-extension.md) has $n+1$.

## Proof

The new point is the only point with the whole extension as its only
open neighbourhood, since $X$ itself is open. Thus it is fixed by every
homeomorphism. On the complement each homeomorphism restricts to one
of $X$. Conversely every homeomorphism of $X$ extends by fixing the new
point, since the only extra open set is the whole extension. This gives
the old orbits and one new singleton. $\blacksquare$
