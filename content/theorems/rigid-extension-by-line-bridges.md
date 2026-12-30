---
name: 'A rigid strongly connected extension by countably many bridges'
kind: general
concerns:
  properties: [rigid, strongly-connected, locally-hausdorff, second-countable]
status: lean
lean: TopologyByExample.LineBridges.extension
---
## Statement

Let $Y$ be Hausdorff with a sequence of open embeddings
$a_n\colon\mathbb R\to Y$ such that the points $a_n(0)$ are
distinct and dense in $Y$. Then $Y$ embeds as an open dense
subspace of a [rigid](../properties/rigid.md),
[strongly connected](../properties/strongly-connected.md),
[locally Hausdorff](../properties/locally-hausdorff.md) space $X$.

The complement is countable, closed and discrete. Every point
there has a real chart. If $Y$ is
[second countable](../properties/second-countable.md), so is $X$.

## Proof

Add [one row of bridges](line-bridges-constant.md) along this
sequence. That result gives strong connectedness, and the
[bound by the number of rows](line-bridges-group-bound.md)
gives rigidity.

Every basic neighbourhood of a bridge meets $Y$ and contains
no other bridge. This gives density and discreteness of the
complement. Around $b_n$ map negative parameters by $a_n$,
positive parameters by $a_{n+1}$ and zero to $b_n$. Hausdorff
separation of the two distinct marks makes this map injective
on a short open interval around zero. The neighbourhoods on
the two sides and at zero are exactly those of the interval,
giving a chart onto an open subset of $X$.

The open copy of $Y$ and these countably many interval charts
give local Hausdorffness. If $Y$ has a countable base, adjoining
countable bases for the charts gives a countable base for $X$.
$\blacksquare$
