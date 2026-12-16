---
name: Meeting $\aleph_1$ dense open sets in a compact second countable Hausdorff space
kind: general
concerns:
  properties: [compact, second-countable, t2, baire]
axioms: [martins-axiom-aleph-one]
status: lean
lean: TopologyByExample.BranchVectors.meet_dense
---
## Statement

Assume [Martin's axiom at $\aleph_1$](../axioms/martins-axiom-aleph-one.md).
In any nonempty [compact](../properties/compact.md)
[second countable](../properties/second-countable.md)
[Hausdorff](../properties/t2.md) space, every family of $\aleph_1$
dense open sets has a common point.

## Proof

Order the nonempty open sets by reverse inclusion. An antichain consists
of disjoint nonempty open sets and is countable, since each one contains
a member of a fixed countable base. For each prescribed dense open set
$G$, require an open set whose closure lies in $G$. This is an upward
closed requirement. It is dense because any nonempty open set meets $G$
in a nonempty open set, inside which regularity supplies a smaller
nonempty open set together with its closure.

By Martin's axiom a filter meets every requirement. The closures of
its members have the finite intersection property by directedness, so
compactness gives a common point. This point belongs to every $G$.
$\blacksquare$
