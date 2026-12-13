---
name: Local connectedness in homogeneous countable dense homogeneous Baire spaces
kind: implication
hypotheses: [t2, second-countable, countable-dense-homogeneous, homogeneous, regular, baire, ~punctiform]
conclusion: locally-connected
status: lean
lean: TopologyByExample.PolishSpaces.homogeneous_cdh_not_punctiform_locallyConnected
---
## Statement

Let $X$ be a [second-countable](../properties/second-countable.md)
[regular](../properties/regular.md) [Hausdorff](../properties/t2.md)
[Baire space](../properties/baire.md) that is both [homogeneous](../properties/homogeneous.md)
and [countable dense homogeneous](../properties/countable-dense-homogeneous.md).
If $X$ is not [punctiform](../properties/punctiform.md), then it is
[locally connected](../properties/locally-connected.md).

## Proof

By homogeneity each point $x$ lies on a nondegenerate compact connected set $K$.
For every open neighbourhood $V$ of $x$, the component of $x$ in $V$ contains
another point. Indeed, if $K$ is not contained in $V$, choose an open
neighbourhood $W$ of $K\setminus V$ whose closure misses $x$. By boundary
bumping the component of $x$ in $K\setminus W$ meets $\overline W$.

Fix a countable base $\mathcal B$. Start with a countable dense set and, for each
of its points $x$ and each $V\in\mathcal B$ containing $x$, adjoin a second point
of the component of $x$ in $V$. Repeat countably often. The resulting countable
dense set $E$ meets no component of any open set in exactly one point. Indeed,
for any $x\in E$ in that open set, a basic neighbourhood of $x$ inside it supplies
a second point in the same component.

This property is invariant under homeomorphisms, so it holds for **every**
countable dense set. If a component $C$ of an open set had empty interior, its
complement would contain a countable dense subset of $X$, by second countability.
Adding one point of $C$ gives a contradiction.

Thus every component of every $V\in\mathcal B$ meets $E$ and there are only
countably many such components altogether. By the Baire property some $p$
misses the boundaries of all their closures. Given a neighbourhood $U$ of $p$,
choose $V\in\mathcal B$ with $p\in V$ and $\overline V\subseteq U$. The closure
of the component of $p$ in $V$ is then a connected neighbourhood of $p$
contained in $U$. Homogeneity transports this neighbourhood basis to every
point. $\blacksquare$
