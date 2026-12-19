---
name: Separability for locally connected R₀ spaces with countable dispersion and a countable homeomorphism group
kind: implication
hypotheses: [r0, locally-connected, has-countable-dispersion-set, countable-homeomorphism-group]
conclusion: separable
status: lean
lean: TopologyByExample.DispersionIsolated.separable_of_countableHomeo
---
## Statement

Every [locally connected](../properties/locally-connected.md)
[R₀](../properties/r0.md) space with a
[countable dispersion set](../properties/has-countable-dispersion-set.md)
and a [countable homeomorphism group](../properties/countable-homeomorphism-group.md)
is [separable](../properties/separable.md).

## Proof

Each [isolated point is closed](r0-has-isolated-point-implies-has-closed-point.md).
Since the [components are open](locally-connected-implies-open-components.md),
there are [only finitely many clopen singletons](open-components-finite-clopen-singletons.md).
Adjoining their points to a countable dispersion set gives a
[countable dense set](locally-connected-dispersion-isolated-dense-union.md). $\blacksquare$
