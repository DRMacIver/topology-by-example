---
name: "An asymmetric suspension has finitely generated total homology iff the space does"
kind: transfer
operator: asymmetric-suspension
rule: iff-all
property: finitely-generated-homology
status: lean
lean: TopologyByExample.DecoratedSuspension.finitelyGeneratedHomologySpace_iff
---
## Statement

The asymmetric suspension [asymmetric suspension](../operators/asymmetric-suspension.md) $S_{\mathrm{asym}}(X)$ has
[finitely generated total homology](../properties/finitely-generated-homology.md) if and
only if $X$ does.

## Proof

Because $S_{\mathrm{asym}}(X)$ is homotopy equivalent to the
[two-pole extension](../operators/two-pole-extension.md) $S(X)$, both spaces have
isomorphic integral singular homology in every degree. Thus $S_{\mathrm{asym}}(X)$ has finitely
generated total homology if and only if $S(X)$ does, which holds if and only if $X$
[does](two-pole-extension-finitely-generated-homology.md). $\blacksquare$
