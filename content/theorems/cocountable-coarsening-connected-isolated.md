---
name: Connectedness of the cocountable coarsening detects isolated points
kind: general
concerns:
  operators: [cocountable-coarsening]
  properties: [compact, metrizable, connected, has-isolated-point, fixed-point-property]
status: lean
lean: TopologyByExample.CocountableAt.connected_iff_isolated
---
## Statement

Let $X$ be [compact](../properties/compact.md) and
[metrizable](../properties/metrizable.md), and let $p\in X$.
The [cocountable coarsening](../operators/cocountable-coarsening.md)
$\mathcal{C}_p(X)$ is [connected](../properties/connected.md)
if and only if every [isolated point](../properties/has-isolated-point.md)
of $X$ equals $p$.

## Proof

*No isolated point away from $p$.* A continuous self-map of the coarsening
either fixes $p$ or [is constant](cocountable-coarsening-constant-or-fixed.md)
and fixes its value. The [fixed-point property implies connectedness](fixed-point-property-implies-connected.md).

*Connected coarsening.* An isolated point $x\ne p$ of $X$ would give a
proper nonempty clopen singleton in the coarsening. It is open because it
misses $p$, and its complement is open because $X$ is Hausdorff and
$\{x\}$ is countable. $\blacksquare$
