---
name: Local compactness in crowded second-countable Hausdorff punctiform spaces with a torsion homeomorphism group
kind: implication
hypotheses: [punctiform, t2, second-countable, torsion-homeomorphism-group, ~has-isolated-point]
conclusion: nowhere-locally-compact
status: lean
lean: TopologyByExample.HomeoGroups.punctiform_torsion_nowhere
---
## Statement

Every [second-countable](../properties/second-countable.md) [Hausdorff](../properties/t2.md)
[punctiform](../properties/punctiform.md) space with a [torsion homeomorphism
group](../properties/torsion-homeomorphism-group.md) and no [isolated
points](../properties/has-isolated-point.md) is [nowhere locally
compact](../properties/nowhere-locally-compact.md).

## Proof

Suppose $K$ is a compact neighbourhood of $x$. As a [compact Hausdorff punctiform
space](sigma-compact-regular-t1-punctiform-implies-zero-dimensional.md), $K$ is zero-dimensional.
Choose a clopen neighbourhood $C$ of $x$ in $K$ contained in the interior of $K$. Then $C$ is open
in the whole space, and closed by compactness.

Extending homeomorphisms of $C$ by the identity gives an embedding of its homeomorphism group as a
subgroup of the original group. Thus $C$ also has a [torsion homeomorphism
group](../properties/torsion-homeomorphism-group.md). As an open subspace it has no isolated
points. It is [countable dense
homogeneous](compact-zero-dim-2nd-t1-no-iso-nonempty-implies-cdh.md). By the [discreteness
theorem](separable-t1-cdh-torsion-implies-discrete.md), it is discrete. This contradicts the
choice of $C$. $\blacksquare$
