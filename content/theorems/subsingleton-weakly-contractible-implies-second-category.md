---
name: A space that has at most one point and is weakly contractible is of second category
kind: implication
hypotheses:
- subsingleton
- weakly-contractible
conclusion: second-category
status: lean
lean: TopologyByExample.ForbiddenTriples.T072
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T072 _ _ hn inferInstance h2)
---
## Statement

If a space $X$ [has at most one point](../properties/subsingleton.md) and [is weakly contractible](../properties/weakly-contractible.md), then $X$ [is of second category](../properties/second-category.md).

## Proof

By the [classification](subsingleton-characterisation.md), $X$ is homeomorphic to the [empty space](../spaces/empty-space/index.md) or the [one-point space](../spaces/one-point-space/index.md), so it is scattered and is a CW-complex and is compact and has a unique path class for each pair of points. It follows that $X$ [is nonempty](weakly-contractible-implies-not-empty-space-property.md), [is simply connected](nonempty-unique-path-class-implies-simply-connected.md), and [is aspherical](subsingleton-implies-aspherical.md).

It follows that $X$ [is contractible](cw-compact-simply-connected-aspherical-implies-contractible.md) and [has an isolated point](scattered-no-isolated-implies-not-contractible.md). Thus $X$ [is of second category](isolated-point-implies-second-category.md). $\blacksquare$

## Examples

* [The empty space](../spaces/empty-space/index.md) is not of second category and has at most one point.
* [Chen's core-compact dcpo](../spaces/chen-dcpo/index.md) is not of second category and is weakly contractible.
* [The one-point space](../spaces/one-point-space/index.md) has at most one point and is weakly contractible.
