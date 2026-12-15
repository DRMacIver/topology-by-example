---
name: Spaces with finitely generated homology have open components
kind: implication
hypotheses:
- finitely-generated-homology
conclusion: open-components
status: lean
lean: TopologyByExample.SatH.openComponents_of_finitelyGeneratedHomology
---
## Statement

Every space with [finitely generated total homology](../properties/finitely-generated-homology.md) has
[open components](../properties/open-components.md).

## Proof

The group $H_0(X;\mathbb{Z})$ is free abelian on the set of path components of $X$. If it is finitely
generated, this set is finite, so $X$ has only finitely many path components. Each connected component
is a union of path components, so $X$ has finitely many connected components as well. Connected
components are always closed. The complement of one of them is a finite union of the others, hence
closed, so each component is also open. Therefore every point has a connected open neighbourhood,
namely its own component. $\blacksquare$
