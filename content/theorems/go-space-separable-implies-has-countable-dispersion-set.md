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
are open. Indeed, let $x\ne a$. Since the space is $T_1$, $x$ has a convex
neighbourhood missing $a$. By convexity this neighbourhood lies on the
same side of $a$ as $x$.

We show that a connected subset $C$ of $X\setminus D$ has at most one
point. Suppose that it contains two points $x<y$. The ray below $y$
contains $x$, the ray above $x$ contains $y$, and together the two rays
cover $X$. Since $C$ is connected, their intersection $(x,y)$ meets $C$.
Thus $(x,y)$ is nonempty and open, so it contains some $d\in D$. Since
$d\notin C$, the two strict rays at $d$ cover $C$. They are disjoint and
open, one contains $x$ and the other contains $y$, which contradicts the
connectedness of $C$. Hence $X\setminus D$ is totally disconnected.
$\blacksquare$
