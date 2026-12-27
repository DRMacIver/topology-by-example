---
name: 'Least towers with a nonnormal successor subspace'
kind: general
concerns:
  properties: [normal, completely-normal]
status: lean
lean: TopologyByExample.GammaTowers.exists_realisable
---
## Statement

Suppose at least one of the following holds.

* [$\mathfrak t>\aleph_1$](../axioms/tower-number-aleph-one.md).
* [$\mathfrak b>\aleph_1$](../axioms/bounding-number-aleph-one.md).
* [Every $Q$-set in Cantor space is countable](../axioms/uncountable-q-set.md).

Then some [chain realised by a tower of least length](../families/gamma-towers/index.md)
has a nonnormal successor subspace, so its space is not
completely normal.

## Proof

*Large tower number.* Use the
[sparse coloured chain](gamma-tower-sparse-construction.md),
which is then [realisable](gamma-tower-sparse-realisation.md).

*Large bounding number.* The
[initial Franklin–Rajagopalan chain](gamma-tower-initial.md)
admits a [common gap bound](../families/gamma-towers/results/bounding.md).
Apply the [colouring construction with this bound](gamma-tower-gap-obstruction.md).

*No uncountable $Q$-set.* Even the initial chain itself has
a nonnormal successor subspace by the
[$Q$-set condition](../families/gamma-towers/results/successor-q.md).

In each case the [successor test](../families/gamma-towers/results/successor-test.md)
also excludes [complete normality](../families/gamma-towers/results/separation.md). $\blacksquare$
