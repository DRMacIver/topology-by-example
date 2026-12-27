---
name: 'Real functions on the Toronto spaces with deletions'
kind: general
concerns:
  properties: [toronto, functionally-countable]
status: lean
lean: TopologyByExample.DeletionToronto.functionally_countable_iff
---
## Statement

The [Toronto space $X_\mu$](initial-segment-deletion-toronto.md)
is [functionally countable](../properties/functionally-countable.md)
if and only if $\mu=\aleph_0$.

## Proof

Write $\nu=\mu^+$. Any two points at or above $\nu$ have
intersecting neighbourhoods since both contain all but at most
$\mu$ points of $[0,\nu)$. Every continuous real function $f$ therefore
has the same value at these points. The fibre of this value is open.
Indeed, it is a countable intersection of open sets, and such
intersections are open since a countable union of exceptional sets
of size at most $\mu$ still has size at most $\mu$. The fibre contains
$\nu$, so at most $\mu$ points are left outside it. If $\mu=\aleph_0$,
this gives countable range.

For uncountable $\mu$, choose $\aleph_1$ points below $\nu$.
These points are isolated and form a [closed set](initial-segment-deletion-cardinals.md).
Assign them distinct real values and take the value zero elsewhere.
The resulting function is locally constant with uncountable range. $\blacksquare$
