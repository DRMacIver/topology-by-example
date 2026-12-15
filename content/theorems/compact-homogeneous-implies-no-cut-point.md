---
name: Compact homogeneous spaces have no cut points
kind: implication
hypotheses: [compact, homogeneous]
conclusion: ~has-cut-point
status: lean
lean: TopologyByExample.ForbiddenTriples.noCutPoint_of_compact_homogeneous
---
## Statement

No [compact](../properties/compact.md)
[homogeneous](../properties/homogeneous.md) space
[has a cut point](../properties/has-cut-point.md).

## Proof

If $X$ had a cut point, [every point would be a cut point](homogeneous-has-cut-point-implies-cut-point-space.md).
Thus $X$ would be [T₀](cut-point-space-implies-t0.md). Since $X$ is
nonempty and compact, it would [have a closed point](compact-t0-nonempty-implies-has-closed-point.md).
By homogeneity $X$ would then be [T₁](homogeneous-has-closed-point-implies-t1.md).
But [no compact T₁ space is a cut-point space](compact-t1-implies-not-cut-point-space.md).
$\blacksquare$
