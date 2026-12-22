---
name: Finitely generated total homology gives finitely many clopen sets
kind: general
concerns: {properties: [finitely-generated-homology]}
status: lean
lean: TopologyByExample.IndependentProjection.finiteClopens_of_fg
---
## Statement

Every space with [finitely generated total homology](../properties/finitely-generated-homology.md)
has only finitely many [clopen subsets](../glossary/clopen-set.md).

## Proof

As in the [proof that the components are open](finitely-generated-homology-implies-open-components.md),
$H_0(X;\mathbb Z)$ is free abelian on the path components, so there are
only finitely many of them. Each connected component is a union of path
components. Thus there are only finitely many connected components and hence
[only finitely many clopen sets](finite-components-finite-clopens.md). $\blacksquare$
