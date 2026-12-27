---
name: 'Failure of stability at the second uncountable cardinal'
kind: general
status: lean
lean: TopologyByExample.TaggedRows.contrast
concerns: {properties: [admits-topological-group-structure, p-space, t2]}
---
## Statement

Suppose there are [more than $\aleph_2$ rows](large-tagged-rows.md)
as in the [tagged row construction](../families/tagged-rows/index.md).
Then there exists a Hausdorff $\mathbb R$-factorizable P-group
that is $\aleph_1$-stable and fails
[$\aleph_2$-stability](real-factorizable-p-group-stability.md).

## Proof

Use the [Boolean group](../families/tagged-rows/values/group.md)
of these rows. It is a [Hausdorff](../families/tagged-rows/values/t2.md)
[P-space](../families/tagged-rows/values/p-space.md), and
[real factorisation](../families/tagged-rows/results/factor.md)
gives [stability at $\aleph_1$](real-factorizable-p-group-stability.md).

Take the identity homomorphism of the group. By
[forgetting the tags](../families/tagged-rows/results/ordinary.md)
its image admits a continuous bijection onto a Hausdorff
space of weight at most $\aleph_2$. Its network weight is
at least its [density](../families/tagged-rows/results/density.md),
which exceeds $\aleph_2$ by the number of tags. $\blacksquare$
