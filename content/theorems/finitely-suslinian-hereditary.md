---
name: 'Local connectedness inherited by connected subsets'
kind: general
concerns: {properties: [compact, metrizable, connected, locally-connected]}
status: lean
lean: TopologyByExample.IsFinitelySuslinian.hereditarilyLocallyConnected
---
## Statement

Let $X$ be a compact metric space. Suppose it is *finitely Suslinian*.
This means that for every $\varepsilon>0$, any pairwise disjoint family of
subcontinua of diameter at least $\varepsilon$ is finite. Then every
connected subset of $X$ is [locally connected](../properties/locally-connected.md).
The subset need not be closed.

## Proof

*Compact connected subsets.* Let $K$ be a subcontinuum. For $x\in K$
and $r>0$ consider the components of $K\cap\overline B(x,r)$. If the ball
contains $K$, there is only one. Otherwise every component hits the sphere
by boundary bumping. Indeed, a component missing the sphere would have
a relatively clopen neighbourhood missing it, since in a compact Hausdorff
space components are intersections of clopen neighbourhoods. This neighbourhood
would be clopen in $K$, contradicting connectedness.

In the latter case every component meeting $B(x,r/2)$ has diameter at least $r/2$.
In either case there are only finitely many such components, each closed.
Removing from
$K\cap B(x,r/2)$ those not containing $x$ leaves a neighbourhood of $x$
inside its component of the closed ball. This proves local connectedness
of $K$.

*Dense connected subsets.* The empty space is locally connected.
Given a nonempty connected subset $S$ of $X$,
apply the first step to $K=\overline S$. As a locally connected compact
metric space, $K$ is [locally path connected](completely-metrizable-locally-connected-implies-locally-path-connected.md).
Take a proper open subset $U$ of $S$ and a point $x\in U$.
Choose $r>0$ with $S\cap\overline B(x,2r)\subset U$.

We claim that any pairwise disjoint family of clopen subsets of $U$
meeting $B(x,r)$ is finite. Extend each member $A$ to an open set $V_A$
of $K$ with $V_A\cap S=A$. The extensions are disjoint by density.
Choose $a\in A\cap B(x,r)$ and let $W$ be its component in $V_A$.
Then $W\cap S$ is open in $S$ and closed in $U$, since $W$ is open in
$K$ and closed in $V_A$. If $W\cap S$ stayed inside $\overline B(x,2r)$,
its closure in $S$ would lie in $U$, making $W\cap S$ a proper nonempty
clopen subset of $S$. So $W$ has a point more than $2r$ from $x$.
A path to it from $a$ in $W$ gives a continuum of diameter greater than
$r$. Finite Suslinianity gives the claim.

*Open components.* The intersection $Q_x$ of the clopen neighbourhoods of
$x$ in $U$ is itself a neighbourhood of $x$. To see this, take a maximal
disjoint family of clopen sets in $U$ avoiding $x$ and meeting $B(x,r)$.
Such a family exists by the union of chains argument. By the claim its union
$D$ is clopen. Then $(U\cap B(x,r))\setminus D\subset Q_x$, since otherwise
a clopen set avoiding $x$ with $D$ removed could be added.

Points of $Q_x$ have exactly the same clopen neighbourhoods as $x$.
Applying the argument at each of them makes $Q_x$ open. It is closed
by construction. A separation of $Q_x$ would then be clopen in $U$,
contrary to its definition. So $Q_x$ is the component of $x$ in $U$.
All components of open subsets of $S$ are open, as required. $\blacksquare$
