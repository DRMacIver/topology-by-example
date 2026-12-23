---
name: "The double-power-continuum single-point blow-up preserves collectionwise Hausdorffness"
kind: transfer
operator: single-point-super-blowup
clauses:
  - [~arg1.collectionwise-hausdorff, result.collectionwise-hausdorff]
status: lean
lean: TopologyByExample.IndiscreteProducts.blowBy_collectionwise
---
## Statement

If $X$ is [collectionwise Hausdorff](../properties/collectionwise-hausdorff.md), then so is its [double-power-continuum single-point blow-up](../operators/single-point-super-blowup.md) $\hat X$.

## Proof

If $X$ is empty, so is $\hat X$ and there is nothing to prove, so suppose that $X$ is nonempty. Every open set of $\hat X$ is the preimage of an open set of $X$ under the map $r$ collapsing the added points to the chosen point $b$, and $X$ embeds in $\hat X$. The class of points indistinguishable from $b$ in $\hat X$ has at least two elements. A closed discrete set $D$ of $\hat X$ cannot meet the class of $b$, since it would then contain the whole class, while a discrete set contains no two indistinguishable points. So it is a closed discrete set of $X$. Disjoint open neighbourhoods of its points in $X$ pull back under $r$ to disjoint open neighbourhoods in $\hat X$. $\blacksquare$
