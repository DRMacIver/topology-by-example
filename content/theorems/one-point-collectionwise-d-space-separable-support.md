---
name: 'Countable sets at infinity over collectionwise Hausdorff D-spaces of pointwise countable type'
kind: general
concerns:
  properties: [collectionwise-hausdorff, van-douwen-d-space, pointwise-countable-type, alpha-4]
  operators: [one-point-compactification]
status: lean
lean: TopologyByExample.OnePointTests.support_dSpace
---
## Statement

Let $X$ be a [collectionwise Hausdorff](../properties/collectionwise-hausdorff.md)
[D-space in the sense of van Douwen](../properties/van-douwen-d-space.md)
of [pointwise countable type](../properties/pointwise-countable-type.md).
Let $S$ be countable in the [one-point compactification](../operators/one-point-compactification.md)
$X^*$.

* If $\infty\in\overline S$, some sequence in $S$ converges to $\infty$.
* If $X^*$ has [$\alpha_4$](../properties/alpha-4.md), the neighbourhood
  filter at $\infty$ restricted to $S$ has a countable base.

## Proof

Let $Y$ be the closure of $S\cap X$ in $X$. This is
[Lindelöf](collectionwise-hausdorff-d-space-separable-closures.md).
As a closed subspace it is a [D-space](closed-subspace-van-douwen-d-space.md)
and is collectionwise Hausdorff, since its closed discrete sets
remain closed and discrete in $X$. A compact witness of countable
character at $y\in Y$ restricts to one in $Y$. Indeed, to test the
restricted outer base on an open neighbourhood in $Y$, add
$X\setminus Y$ to it and apply the original outer base. Thus $Y$ is
[paracompact](collectionwise-hausdorff-lindelof-pointwise-type-d-space-paracompact.md).

The natural map $Y^*\to X^*$ fixing infinity is a closed embedding.
A closed compact set in $X$ restricts to one in $Y$, and every
closed compact set in $Y$ is closed and compact in $X$. These facts
identify the neighbourhoods at infinity, and the image has open
complement $X\setminus Y$.

Now $S\subseteq Y^*$, so the first assertion follows by
[selecting a sequence at infinity](one-point-closed-countably-compact-escape.md)
in $Y^*$. Indeed, closed countably compact subspaces of a D-space
[are compact](one-point-van-douwen-d-space-selection.md).

For the second assertion, $\alpha_4$ restricts to $Y^*$, so $Y$
is [weakly locally compact](one-point-van-douwen-d-space-selection.md).
It is therefore [locally relatively compact](van-douwen-d-space-cwh-weak-implies-locally-relatively-compact.md).
Use the [countable base on traces](one-point-lindelof-closures-traces.md)
in $Y^*$, where the closure of every countable subset of $Y$ is
Lindelöf since $Y$ is Lindelöf. The embedding gives the same
trace on $S$ in $X^*$. $\blacksquare$
