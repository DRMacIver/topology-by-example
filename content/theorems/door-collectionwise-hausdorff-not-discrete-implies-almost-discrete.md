---
name: 'Nondiscrete collectionwise Hausdorff door spaces are almost discrete'
kind: implication
hypotheses: [door, collectionwise-hausdorff, ~discrete]
conclusion: almost-discrete
status: lean
lean: TopologyByExample.CollectionwiseHausdorffSpace.almostDiscrete
---
## Statement

Nondiscrete collectionwise Hausdorff door spaces are almost discrete.

## Proof

Choose a nonisolated point $x$. If $y\ne x$ is also nonisolated,
then both singletons are closed by the [door property](../properties/door.md).
They form a closed discrete pair, so take disjoint open neighbourhoods
$U,V$ of $x,y$ respectively.

Put $A=\{x\}\cup(V\setminus\{y\})$. If $A$ is open, then
$U\cap A=\{x\}$ is open. If $A$ is closed, then $V\setminus A=\{y\}$
is open. Both possibilities are impossible, so $x$ is the unique
nonisolated point. $\blacksquare$
