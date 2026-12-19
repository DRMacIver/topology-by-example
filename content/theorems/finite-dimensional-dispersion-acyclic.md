---
name: Acyclicity under finite dimension, symmetric specialisation and countable dispersion
kind: implication
hypotheses: [finite-dimensional, r0, has-countable-dispersion-set, path-connected, trivial-first-homology, ~empty-space-property]
conclusion: acyclic
status: lean
lean: TopologyByExample.MonotoneLight.dimension_acyclic
---
## Statement

Let $X$ be a [nonempty](../properties/empty-space-property.md)
[path connected](../properties/path-connected.md)
[finite-dimensional](../properties/finite-dimensional.md)
[$R_0$](../properties/r0.md) space with a
[countable dispersion set](../properties/has-countable-dispersion-set.md).
If $X$ has [trivial first homology](../properties/trivial-first-homology.md),
it is [acyclic](../properties/acyclic.md).

## Proof

Nonemptiness and path connectedness give vanishing of reduced homology
in degree zero. Homology vanishes in degree one by assumption and
[in higher degrees](finite-dimensional-dispersion-homology.md) by
finite dimension, symmetric specialisation and countable dispersion.
$\blacksquare$
