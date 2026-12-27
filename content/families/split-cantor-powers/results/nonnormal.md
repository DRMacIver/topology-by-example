---
name: 'A locally compact countable dense homogeneous space that fails normality'
when: [countable, three]
status: lean
lean: TopologyByExample.SplitPower.SplitSet.nonnormal
order: 15
---
## Statement

Each countable power $X^I$ with at least three factors has a
locally compact, separable, countable dense homogeneous open
subspace that is not normal.

## Proof

The power [fails complete normality](../values/not-completely-normal.md).
Take two separated sets without disjoint open neighbourhoods.
Delete the intersection of their closures. In the resulting open
subspace their relative closures are disjoint closed sets that
cannot be separated, since relatively open sets there are open
in the whole space. This subspace is locally compact because
the power is compact Hausdorff. Apply the
[open subspace result](open-subspaces.md). $\blacksquare$
