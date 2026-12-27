---
name: Fixed points for maps with a homotopy left inverse
order: 4
status: lean
lean: TopologyByExample.CWConnectedSum.Projective.fixed_of_left_inverse
---
## Statement

If $f,g:M\to M$ are continuous and $g\circ f$ is homotopic to the
identity, then $f$ fixes a point.

## Proof

Each of the [five nonzero integral homology groups](homology.md)
is infinite cyclic. On each of them $g_* f_*=1$, so $f_*$ acts by a
sign. Equivalently, since each Betti number is one or zero, the
[Lefschetz number has the parity of the Euler characteristic](../../../theorems/lefschetz-number-parity.md).
The latter is [one](../euler-characteristic-zero.md).
The [fixed-point theorem for odd Euler characteristic](../../../theorems/cw-odd-euler-homeomorphism-fixed-point.md)
therefore applies to this [compact](../compact.md) [CW complex](../cw-complex.md). $\blacksquare$
