---
name: Fan tightness of $C_p(X)$ and selection from $\omega$-covers
kind: general
concerns:
  properties: [completely-regular, countable-fan-tightness, countable-strong-fan-tightness, omega-menger, omega-rothberger]
  operators: [pointwise-function-space]
status: lean
lean: TopologyByExample.PointwiseFunctionSpace.fanTightness_iff_omega
---
## Statement

For a [completely regular](../properties/completely-regular.md) space
$X$, give the continuous real functions $C_p(X)$ the
[pointwise topology](../operators/pointwise-function-space.md).

* $C_p(X)$ has [countable fan tightness](../properties/countable-fan-tightness.md)
  if and only if $X$ is [ω-Menger](../properties/omega-menger.md).
* $C_p(X)$ has [countable strong fan tightness](../properties/countable-strong-fan-tightness.md)
  if and only if $X$ is [ω-Rothberger](../properties/omega-rothberger.md).

## Proof

Since $\mathbb R$ is metrizable, the selection arguments with
[finitely many functions](pointwise-function-space-countable-fan-tightness.md)
or [one function](pointwise-function-space-countable-strong-fan-tightness.md)
apply. Conversely, the path from $0$ to $1$ in the $T_1$ space
$\mathbb R$ gives both reflections, for
[finite choices](pointwise-function-space-countable-fan-tightness-domain.md)
and [single choices](pointwise-function-space-countable-strong-fan-tightness-domain.md). $\blacksquare$
