---
name: Pseudocompact spaces with open components have finitely many clopen sets
kind: general
concerns: {properties: [pseudocompact, open-components]}
status: lean
lean: TopologyByExample.IndependentProjection.finiteClopens_of_pseudocompact_openComponents
---
## Statement

A [pseudocompact](../properties/pseudocompact.md) space $X$ with
[open components](../properties/open-components.md) has only finitely many
[clopen subsets](../glossary/clopen-set.md).

## Proof

If there were infinitely many components, choose distinct ones
$C_0,C_1,\ldots$. Set $f(x)=n$ for $x\in C_n$ and $f(x)=0$ on all
remaining components. Each point has an open neighbourhood on which $f$
is constant, namely its own component. Thus $f$ is a continuous unbounded
real function, contrary to pseudocompactness. There are therefore finitely
many components and hence [finitely many clopen sets](finite-components-finite-clopens.md).
$\blacksquare$
