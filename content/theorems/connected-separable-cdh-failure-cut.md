---
name: A cut point forced by failure of strong 2-homogeneity
kind: general
concerns:
  properties: [connected, separable, countable-dense-homogeneous, strongly-2-homogeneous, has-cut-point]
status: lean
lean: TopologyByExample.HomogeneousCut.hasCutPoint_of_failure
---
## Statement

Every connected separable
[countable dense homogeneous](../properties/countable-dense-homogeneous.md)
space failing [strong $2$-homogeneity](../properties/strongly-2-homogeneous.md)
has a [cut point](../properties/has-cut-point.md).

## Proof

If every puncture were connected, we could match ordered pairs of
distinct points as follows. First match the first entries using the
[finite stabiliser result](separable-cdh-finite-motions.md) with
no points fixed. In the connected puncture at the destination of
the first entry use the same result to match the second entries
while fixing the first. $\blacksquare$
