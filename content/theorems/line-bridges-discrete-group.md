---
name: 'Discreteness of the homeomorphism group in the presence of a dense row'
kind: general
concerns:
  properties: [compact-open-homeo-group, nontrivial-point-stabilizers]
status: lean
lean: TopologyByExample.LineBridges.Rows.discrete_group
---
## Statement

The [compact-open topology](../properties/compact-open-homeo-group.md)
on the homeomorphism group of the
[space with rows of bridges](line-bridges-constant.md) is discrete
when one row is dense.

## Proof

Use the first bridge in a dense row. Every homeomorphism maps
the marked rays in the
[graph of inseparable pairs](line-bridges-trivial-stabilizer.md)
in order, so it permutes the bridges. Each bridge has a
neighbourhood containing no other bridge, hence is isolated in
its orbit. Fixing the first bridge forces a homeomorphism to
fix the initial mark of its ray, and thus to be the identity.
Apply the [isolated orbit point test](compact-open-isolated-orbit-point.md).
$\blacksquare$
