---
name: Fixed points for maps with a homotopy left inverse
order: 4
status: lean
lean: TopologyByExample.CWConnectedSum.Quaternionic.fixed_of_left_inverse
---
## Statement

If $f,g:M\to M$ are continuous and $g\circ f$ is homotopic
to the identity then $f$ has a fixed point.

## Proof

All [positive Betti numbers](homology.md) are at most one, and
the [Euler characteristic](../euler-characteristic-zero.md) is one.
Since the space is [connected](../connected.md), the same rank
bound holds in degree zero. Apply the
[odd Euler characteristic criterion](../../../theorems/cw-odd-euler-homeomorphism-fixed-point.md)
to this [compact](../compact.md) [CW complex](../cw-complex.md).
$\blacksquare$
