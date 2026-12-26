---
name: Separable GO-spaces have countable dispersion sets
kind: implication
hypotheses: [go-space, separable]
conclusion: has-countable-dispersion-set
status: lean
lean: TopologyByExample.hasCountableDispersionSet_of_separable_goSpace
---
## Statement

Every [separable](../properties/separable.md) [GO-space](../properties/go-space.md)
has a [countable dispersion set](../properties/has-countable-dispersion-set.md).

## Proof

Let $D$ be a countable dense set and choose an order for which each point
has a base of convex neighbourhoods. Both strict rays at any point $a$
are open. Indeed, each point on either side has a convex neighbourhood
missing $a$, hence contained in that ray.

Suppose a connected subset of $X\setminus D$ contains two points $x<y$.
The ray below $y$ and the ray above $x$ cover this subset and both meet
it. By connectedness their intersection meets it too. Thus $(x,y)$ is
nonempty and open, so it contains some $d\in D$. The two strict rays at
$d$ now separate the subset, a contradiction. $\blacksquare$
