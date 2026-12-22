---
name: "The double-power-continuum single-point blow-up and large closed discrete sets"
kind: transfer
operator: single-point-super-blowup
rule: iff-all
property: closed-discrete-continuum
status: lean
lean: TopologyByExample.IndiscreteProducts.blowBy_discrete
---
## Statement

The [double-power-continuum single-point blow-up](../operators/single-point-super-blowup.md) $\hat X$ has [a closed discrete subset of cardinality $\mathfrak{c}$](../properties/closed-discrete-continuum.md) if and only if $X$ does.

## Proof

If $X$ is empty, so is $\hat X$ and there is nothing to prove, so suppose that $X$ is nonempty. Every open set of $\hat X$ is the preimage of an open set of $X$ under the map $r$ collapsing the added points to the chosen point $b$, and $X$ embeds in $\hat X$. The class of points indistinguishable from $b$ in $\hat X$ has at least two elements. A closed discrete set of $\hat X$ cannot meet the class of $b$, since it would then contain the whole class, while a discrete set contains no two indistinguishable points. So it is a closed discrete set of $X$ of the same size. Conversely, if $D$ is closed and discrete in $X$ then so is $D\setminus\{b\}$, whose preimage $r^{-1}(D\setminus\{b\})$ is a closed discrete copy of it in $\hat X$. Removing one point does not change an infinite cardinality. $\blacksquare$
