---
name: "Vanishing of higher integral homology in weak Hausdorff spaces of dimension at most one"
kind: general
concerns: {properties: [weak-hausdorff, dim-at-most-one, torsion-free-homology]}
status: lean
lean: TopologyByExample.CurveHomology.higher
references:
  - {source: eda-kawamura-2000, locator: "Theorem 2.1", note: "The one-dimensional normal Hausdorff case."}
---
## Statement

For a [weak Hausdorff](../properties/weak-hausdorff.md) space $X$ of
[dimension at most one](../properties/dim-at-most-one.md), the singular
homology groups $H_i(X;\mathbb Z)$ vanish for every $i\ge 2$.

## Proof

The image of any compact Hausdorff space in $X$ is
[Hausdorff](weak-hausdorff-compact-hausdorff-image.md) and closed.
It inherits the dimension bound, giving the required factorisation
in the [compact test](compact-test-curve-homology.md). $\blacksquare$
