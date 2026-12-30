---
name: 'Surrounding a locally countable space with two circles'
kind: general
concerns:
  properties: [locally-countable, locally-compact, t2, locally-one-euclidean, countable-spread, hereditarily-separable, countably-compact]
status: lean
lean: TopologyByExample.HalfLineBridges.exists_representation
---
## Statement

Let $X$ be a [locally countable](../properties/locally-countable.md)
[locally compact](../properties/locally-compact.md)
[Hausdorff](../properties/t2.md) space with at most countably many
isolated points. It embeds as a closed subspace of a
[locally 1-Euclidean](../properties/locally-one-euclidean.md) space $Y$
whose complement of $X$ is a dense compact open union of two open circles.

For each of compactness, countable compactness, the Lindelöf property,
countable spread and hereditary separability, $Y$ has the property
if and only if $X$ does. If $X$ is nonempty, $Y$ is connected,
has no [cut point](../properties/has-cut-point.md) and is not Hausdorff.

## Proof

Take the [compact open bases built from disjoint tails](locally-countable-disjoint-tail-basis.md).
Their singleton bases occur at the isolated points, of which there are
only countably many. Thus the [two-circle construction](two-circle-real-charts.md)
applies and gives all the stated properties. $\blacksquare$
