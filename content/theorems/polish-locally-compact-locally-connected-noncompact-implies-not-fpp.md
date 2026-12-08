---
name: Noncompact locally compact locally connected Polish spaces lack the fixed-point property
kind: implication
hypotheses:
- completely-metrizable
- separable
- locally-compact
- locally-connected
- ~compact
conclusion: ~fixed-point-property
status: lean
lean: TopologyByExample.PolishSpaces.not_fixedPointProperty_of_locallyCompact_locallyConnected_noncompact
---
## Statement

No non-[compact](../properties/compact.md), [locally compact](../properties/locally-compact.md), [locally connected](../properties/locally-connected.md), [completely metrizable](../properties/completely-metrizable.md), [separable](../properties/separable.md) space has the [fixed-point property](../properties/fixed-point-property.md).

## Proof

A compact exhaustion produces a nested sequence of unbounded open connected components outside the exhaustion levels, and local path-connectedness yields a continuous ray $\gamma : [0, \infty) \to X$ escaping faster than a continuous exhaustion function $g : X \to [0, \infty)$, so $x \mapsto \gamma(g(x))$ has no fixed point. $\blacksquare$
