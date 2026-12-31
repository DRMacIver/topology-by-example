---
name: 'Strongly zero-dimensional collectionwise Hausdorff $T_0$ spaces with open components and closed compact neighbourhoods are ultraparacompact'
kind: implication
hypotheses: [strongly-zero-dimensional, t0, locally-relatively-compact, collectionwise-hausdorff, open-components]
conclusion: ultraparacompact
status: lean
lean: TopologyByExample.ClosedPointRetraction.cwh_open
---
## Statement

A [strongly zero-dimensional](../properties/strongly-zero-dimensional.md)
[collectionwise Hausdorff](../properties/collectionwise-hausdorff.md)
[$T_0$](../properties/t0.md) space with
[open components](../properties/open-components.md) that is
[locally relatively compact](../properties/locally-relatively-compact.md)
is [ultraparacompact](../properties/ultraparacompact.md).

## Proof

*Retracting onto the closed points.* Write $P$ for the subspace of
closed points of $X$. Each $\overline{\{x\}}$ is a closed subset of a
compact set, so by $T_0$ it contains a closed point. Two distinct closed
points form a closed discrete set and hence have disjoint open
neighbourhoods. Thus $P$ is Hausdorff and the closed point $r(x)$ of
$\overline{\{x\}}$ is unique.

We show that $r:X\to P$ is continuous. Let $p=r(x)$ lie in an open set
$U$ and take a closed compact neighbourhood $K$ of $p$. A point
$y\in K\setminus U$ has $r(y)\ne p$, since any neighbourhood of $r(y)$
contains $y$. Separate $p$ from $r(y)$ by disjoint open sets. The one
containing $r(y)$ also contains $y$. Finitely many of these sets cover
the compact set $K\setminus U$. Intersecting the corresponding
neighbourhoods of $p$ with the interior of $K$ gives an open
neighbourhood $V$ of $p$ with $\overline V\subseteq U$. Now $x\in V$,
and $r(z)\in\overline V\subseteq U$ for every $z\in V$.

*The fibres are the components.* Each closed point has a
compact neighbourhood whose image under $r$ is a compact neighbourhood
in $P$. Hence $P$ is locally compact Hausdorff, so real continuous
functions separate its points.

Every real continuous function on $X$ is constant on connected sets.
Indeed, its fibres at two distinct values are disjoint zero sets and
are separated by a clopen set. Applying this to functions pulled back
from $P$ shows that $r$ is constant on each component. Conversely
$x$ and $r(x)$ form a connected pair, so the fibres are exactly the
components. They are open, and any open set containing $p\in P$
contains the whole fibre over $p$. Hence the components form a pairwise
disjoint open refinement of any open cover. $\blacksquare$
