---
name: The inverse limit is a dendrite
status: lean
lean: TopologyByExample.UniversalDendriteConstruction.nondegenerate_dendrite
references:
  - {source: nadler-continuum-theory, locator: "10.36–10.37, pp. 180–185"}
---
## Statement

The universal dendrite $D_\omega$ is a nondegenerate dendrite.

## Proof

The initial interval is a dendrite, and
[attaching an interval at one point preserves this property](../../../theorems/interval-attachment-dendrites.md).
Thus every $X_n$ is a dendrite. The projection $f_n:X_{n+1}\to X_n$
is onto. Its fibre at $p_n$ is the newly attached interval, and every
other fibre is a singleton, so it is monotone.

The [inverse limit of dendrites with monotone bonds](../../../theorems/monotone-inverse-limit-dendrites.md)
is a dendrite. The retained inclusion of $X_0=I$ into the limit is
injective, since projection back to $X_0$ is its left inverse.
Consequently the limit is nondegenerate. $\blacksquare$
