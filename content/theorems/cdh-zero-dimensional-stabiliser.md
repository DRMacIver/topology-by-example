---
name: Density determines pointwise stabiliser size in crowded zero-dimensional second-countable CDH spaces
kind: general
concerns:
  properties: [second-countable, countable-dense-homogeneous, zero-dimensional, has-isolated-point]
status: lean
lean: TopologyByExample.HomeoGroups.mk_pointwiseStabilizer_zeroDimensional
---
## Statement

Let $X$ be [zero-dimensional](../properties/zero-dimensional.md), [second-countable](../properties/second-countable.md) and [countable dense homogeneous](../properties/countable-dense-homogeneous.md), with no [isolated points](../properties/has-isolated-point.md). If $K\subseteq X$ is dense, only the identity fixes $K$ pointwise. If $K$ is not dense, exactly $2^{\aleph_0}$ homeomorphisms fix $K$ pointwise.

## Proof

Second countability gives separability, so $X$ is [$T_0$](separable-cdh-implies-t0.md), hence [totally separated](zero-dimensional-t0-implies-totally-separated.md) and therefore [Hausdorff](totally-separated-implies-t2.md). The fixed point set of any homeomorphism is closed, proving the dense case.

Otherwise choose $x\notin\overline K$ and a clopen neighbourhood $C$ of $x$ missing $K$. The [clopen germ theorem](cdh-clopen-germs.md) gives continuum many homeomorphisms fixing the complement of $C$ pointwise. The [upper bound](cdh-second-countable-finite-stabiliser.md) holds for the entire group. $\blacksquare$
