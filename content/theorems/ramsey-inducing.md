---
name: Ramsey selection passes to induced topologies
kind: general
concerns:
  properties: [alpha-3]
status: lean
lean: TopologyByExample.Alpha.Ramsey.inducing
---
## Statement

Suppose $f:X\to Y$ induces the topology of $X$ and $Y$ has the
[Ramsey property](bisequential-ramsey.md). Then so does $X$.

## Proof

Apply the Ramsey property to the images of the array and its limits.
The resulting infinite set of indices works in $X$, since every
neighbourhood of the final limit contains the preimage of a
neighbourhood of its image. $\blacksquare$
