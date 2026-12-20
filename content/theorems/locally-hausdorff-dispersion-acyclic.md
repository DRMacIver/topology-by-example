---
name: Acyclicity under local Hausdorffness and countable dispersion
kind: implication
hypotheses: [locally-hausdorff, has-countable-dispersion-set, path-connected, trivial-first-homology, ~empty-space-property]
conclusion: acyclic
status: lean
lean: TopologyByExample.MonotoneLight.locallyHausdorff_acyclic
---
## Statement

Let $X$ be a [nonempty](../properties/empty-space-property.md)
[path connected](../properties/path-connected.md)
[locally Hausdorff](../properties/locally-hausdorff.md) space with a
[countable dispersion set](../properties/has-countable-dispersion-set.md).
If $X$ has [trivial first homology](../properties/trivial-first-homology.md),
it is [acyclic](../properties/acyclic.md).

## Proof

The first homology vanishes by hypothesis and
[all higher homology vanishes](locally-hausdorff-dispersion-homology.md)
by countable dispersion and local Hausdorffness. Nonemptiness and path
connectedness give vanishing of reduced homology in degree zero.
$\blacksquare$
