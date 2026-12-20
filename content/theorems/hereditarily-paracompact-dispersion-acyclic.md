---
name: Acyclicity under hereditary paracompactness and countable dispersion
kind: implication
hypotheses: [hereditarily-paracompact, t1, has-countable-dispersion-set, path-connected, trivial-first-homology, ~empty-space-property]
conclusion: acyclic
status: lean
lean: TopologyByExample.MonotoneLight.acyclic
---
## Statement

Let $X$ be a [nonempty](../properties/empty-space-property.md)
[path connected](../properties/path-connected.md)
[hereditarily paracompact](../properties/hereditarily-paracompact.md)
[$T_1$](../properties/t1.md) space with a
[countable dispersion set](../properties/has-countable-dispersion-set.md).
If $X$ has [trivial first homology](../properties/trivial-first-homology.md),
it is [acyclic](../properties/acyclic.md).

## Proof

Reduced homology vanishes in degree zero by path connectedness and
nonemptiness, in degree one by hypothesis, and in every higher degree by
the [homology theorem](hereditarily-paracompact-dispersion-homology.md).
$\blacksquare$
