---
name: Four tests for separability in spaces with countable dispersion
kind: general
concerns: {properties: [r0, has-countable-dispersion-set, locally-connected, open-path-components, separable, countable-chain-condition, weakly-lindelof, has-isolated-point]}
status: lean
lean: TopologyByExample.DispersionPathDensity.separability_criteria
---
## Statement

Let $X$ be an [R₀](../properties/r0.md) space with a
[countable dispersion set](../properties/has-countable-dispersion-set.md).
Suppose that $X$ is [locally connected](../properties/locally-connected.md)
or has [open path components](../properties/open-path-components.md).
The following are equivalent.

1. $X$ is [separable](../properties/separable.md).
2. $X$ satisfies the [countable chain condition](../properties/countable-chain-condition.md).
3. $X$ is [weakly Lindelöf](../properties/weakly-lindelof.md).
4. $X$ has at most countably many [isolated points](../properties/has-isolated-point.md).

## Proof

Separability implies the [countable chain condition](separable-implies-countable-chain-condition.md),
which implies [weak Lindelöfness](countable-chain-condition-implies-weakly-lindelof.md).

In a locally connected space the connected components are open.
Weak Lindelöfness then makes the set of isolated points
[countable](r0-open-components-weakly-lindelof-isolated.md).
The same conclusion holds for [open path components](r0-open-path-components-weakly-lindelof-isolated.md).

Finally add all the isolated points to a countable dispersion set.
For locally connected $X$ the union is [dense](locally-connected-dispersion-isolated-dense-union.md).
For open path components the union contains every singleton path component,
and the remaining points are [sequential limits](dispersion-path-sequential-density.md)
of points in the dispersion set. Thus in either case we obtain a countable dense set.
$\blacksquare$
