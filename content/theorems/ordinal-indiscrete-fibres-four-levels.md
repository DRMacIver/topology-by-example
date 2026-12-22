---
name: Selecting four levels of a finite chain of indiscrete fibres
kind: general
concerns:
  properties: [artinian, hereditarily-connected, has-isolated-point, has-closed-point,
    homeomorphism-fixed-point-property, nontrivial-point-stabilizers, abelian-homeomorphism-group,
    torsion-homeomorphism-group, finite-homeomorphism-group]
status: lean
lean: TopologyByExample.OrdinalFibres.four_levels_suffice
---
## Statement

Consider a [finite chain of nonempty indiscrete fibres](ordinal-indiscrete-fibres-finite-levels.md)
with at least two levels and at least one nonsingleton fibre. It is possible to
retain at most four levels, including both ends, preserving all three of the
following data.

* The set of common upper bounds for the fibre sizes.
* Whether a singleton fibre occurs.
* Whether at least two distinct fibres are nonsingletons.

In particular, the tests for the endpoints, injective paths and
homeomorphism group in the [finite chain construction](ordinal-indiscrete-fibres-finite-levels.md)
give the same answers on the shorter list.

## Proof

Keep the first and last levels and a level of maximum size. The last
choice preserves every common upper bound. Its fibre is a nonsingleton.

If both end fibres are nonsingletons, they already witness the third
condition. In this case also keep a singleton fibre if one exists.
Otherwise an end fibre is a singleton. If at least two nonsingleton
fibres occur, keep one distinct from the chosen fibre of maximum size.
In either case at most four levels have been kept, and removing the
others preserves all three data.

The end sizes determine the tests for isolated points, closed points
and injective paths. The maximum size determines whether all fibres are
finite and whether all have at most two points. Together with the last
two data above, these are exactly the tests for the homeomorphism group.
$\blacksquare$
