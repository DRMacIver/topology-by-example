---
name: "The double-power-continuum single-point blow-up and countable extent"
kind: transfer
operator: single-point-super-blowup
rule: iff-all
property: countable-extent
status: lean
lean: TopologyByExample.IndiscreteProducts.blowBy_extent
---
## Statement

The [double-power-continuum single-point blow-up](../operators/single-point-super-blowup.md) $\hat X$ has [countable extent](../properties/countable-extent.md) if and only if $X$ does.

## Proof

If $X$ is empty, so is $\hat X$ and there is nothing to prove, so suppose that $X$ is nonempty. Every open set of $\hat X$ is the preimage of an open set of $X$ under the map $r$ collapsing the added points to the chosen point $b$, and $X$ embeds in $\hat X$. The class of points indistinguishable from $b$ in $\hat X$ has at least two elements. Suppose $X$ has countable extent and $A\subseteq\hat X$ is uncountable. If $r(A)$ is countable then two points of $A$ are indistinguishable, and each is an accumulation point of the set containing the other. Otherwise $r(A)$ has an accumulation point $y$ in $X$, and every neighbourhood of $y$ in $\hat X$ contains a point of $A$ whose image is not $y$, so $y$ is an accumulation point of $A$.

Conversely let $D\subseteq X$ be uncountable. Then $D\setminus\{b\}$, viewed in $\hat X$, is uncountable and has an accumulation point $z$. Every neighbourhood of $r(z)$ in $X$ pulls back to one of $z$, so it contains a point $d$ of $D\setminus\{b\}$ different from $z$, and $d\ne r(z)$ because $d$ is the only point over $d\ne b$. So $r(z)$ is an accumulation point of $D$. $\blacksquare$
