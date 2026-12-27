---
name: A bridged sum is Hausdorff iff both summands are
kind: transfer
operator: bridged-sum
rule: iff-all
property: t2
status: lean
lean: TopologyByExample.BridgedSum.t2_iff
---
## Statement

The [bridged sum](../operators/bridged-sum.md) $\operatorname{Br}(X,Y)$ is
[Hausdorff](../properties/t2.md) if and only if $X$ and $Y$
are both Hausdorff.

## Proof

If the summands are Hausdorff, the retractions onto the interval and
the nonempty summands form a family of maps into Hausdorff spaces that
distinguishes points. For any two distinct points choose such a map with
distinct images. The inverse images of disjoint open neighbourhoods of
the images are disjoint open neighbourhoods of the original points.

Conversely, both summands are subspaces of the bridged sum, and
Hausdorffness passes to subspaces. $\blacksquare$
