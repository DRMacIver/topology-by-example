---
name: Locally orderable spaces are aspherical
kind: implication
hypotheses: [locally-orderable]
conclusion: aspherical
status: lean
lean: TopologyByExample.OrderedContraction.aspherical
---
## Statement

Every [locally orderable](../properties/locally-orderable.md)
space is [aspherical](../properties/aspherical.md).

## Proof

First suppose $Y$ is simply connected and locally orderable.
Each [refined path component](path-component-refinement.md) is still
simply connected since paths and homotopies lift. Its
[first integral homology vanishes](simply-connected-implies-trivial-first-homology.md),
and it has an [ordered basis](path-component-refinement-ordered-basis.md).
It is $T_1$ since it is locally Hausdorff. Thus every map of a sphere
into this refined component [contracts](ordered-charts-compact-nullhomotopy.md).
The component is [weakly contractible](../properties/weakly-contractible.md),
hence [aspherical](weakly-contractible-implies-aspherical.md).
Testing [asphericity on refined path components](path-component-refinement-aspherical.md)
shows that $Y$ is aspherical.

For an arbitrary locally orderable space $X$, again take its refined
path components. Each is path connected with a basis of open
path-connected ordered sets. Its [universal cover](ordered-basis-subgroup-cover.md)
is locally orderable and simply connected, hence aspherical by the
first paragraph. A covering induces isomorphisms on homotopy groups
in all degrees at least two, so each refined component is aspherical.
This proves the claim for $X$. $\blacksquare$
