---
name: 'Locally countable submetacompact spaces are σ-discrete'
kind: implication
hypotheses: [submetacompact, locally-countable]
conclusion: sigma-discrete
status: lean
lean: TopologyByExample.Develop.discrete_of_local_countable
---
## Statement

A [submetacompact](../properties/submetacompact.md)
[locally countable](../properties/locally-countable.md)
space $X$ is [$\sigma$-discrete](../properties/sigma-discrete.md).

## Proof

Split the singletons of $X$ into
[countably many locally finite families](submetacompact-locally-countable-singletons.md).
The union of each such family is locally finite as a subspace, since
each point has a neighbourhood meeting only finitely many singletons
of the family. Each union is therefore
[$\sigma$-discrete](locally-finite-implies-sigma-discrete.md).
Combining the countably many discrete covers gives the result. $\blacksquare$
