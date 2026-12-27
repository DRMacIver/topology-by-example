---
name: 'σ-locally finite $\pi$-bases in compact extensions by one point'
kind: general
concerns:
  properties: [compact, sigma-locally-finite-pi-base, countable-pi-weight]
status: lean
lean: TopologyByExample.SigmaLocallyFinitePiBase.extend_iff
---
## Statement

Suppose $X$ is an open subspace of a [compact](../properties/compact.md)
space $Y$, and $Y\setminus X$ consists of one point. Then $Y$ has a
[σ-locally finite $\pi$-base](../properties/sigma-locally-finite-pi-base.md)
if and only if $X$ has [countable $\pi$-weight](../properties/countable-pi-weight.md).

## Proof

A compact space is weakly Lindelöf, so any σ-locally finite
$\pi$-base of $Y$ is
[countable](weakly-lindelof-sigma-locally-finite-pi-base-imply-countable-pi-weight.md).
Now [restrict to the open subspace](countable-pi-weight-open-subspace.md).

Conversely, a countable $\pi$-base of $X$ refines every open set
of $Y$ that meets $X$. If the extra point is
isolated, add its singleton to the family. The result is a
[countable and hence σ-locally finite $\pi$-base](countable-pi-weight-implies-sigma-locally-finite-pi-base.md)
of $Y$. $\blacksquare$
