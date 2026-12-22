---
name: "The double-power-continuum single-point blow-up preserves collectionwise Hausdorffness"
kind: transfer
operator: single-point-super-blowup
clauses:
  - [~arg1.collectionwise-hausdorff, result.collectionwise-hausdorff]
status: lean
lean: TopologyByExample.IndiscreteFibres.blowBy_collectionwise
---
## Statement

If $X$ is [collectionwise Hausdorff](../properties/collectionwise-hausdorff.md), then so is its [double-power-continuum single-point blow-up](../operators/single-point-super-blowup.md) $\hat X$.

## Proof

Every open set of $\hat X$ is the preimage of an open set of $X$ under the map $r$ collapsing the added points to the chosen point $b$, and $X$ embeds in $\hat X$. The class of points indistinguishable from $b$ in $\hat X$ has at least two elements. A closed discrete set $D$ of $\hat X$ cannot meet the class of $b$, so it is a closed discrete set of $X$. Disjoint open neighbourhoods of its points in $X$ pull back under $r$ to disjoint open neighbourhoods in $\hat X$. $\blacksquare$
