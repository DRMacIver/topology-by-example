---
name: 'Fixed points of isometries on bounded symmetric sets'
kind: general
concerns:
  properties: [metrizable, homeomorphism-fixed-point-property]
status: lean
lean: TopologyByExample.PlanarLipschitz.isometry_fixed_iff
---
## Statement

Suppose $K$ is a bounded subset of a real inner product space
and $K=-K$. Every isometric embedding $K\to K$ has a fixed point
if and only if $0\in K$.

## Proof

If $0\in K$, it is [fixed by all these embeddings](isometry-centre-symmetric-set.md).
If $0\notin K$, the isometry $x\mapsto -x$ of $K$ onto itself
has no fixed point. This also disproves the
[homeomorphism fixed-point property](../properties/homeomorphism-fixed-point-property.md)
in that case. $\blacksquare$
