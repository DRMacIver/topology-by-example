---
name: Disjoint chart boxes for coincidences of a generic isotopy
kind: general
concerns: {properties: [compact, locally-n-euclidean, homeomorphism-fixed-point-property, baire]}
status: lean
lean: TopologyByExample.FixedPointIndex.dense_small_chart_boxes
---
## Statement

Let $X$ be a [compact](../properties/compact.md) metric space. Suppose
that for some $m\ge 1$ every point is the image of $0$ under an open
embedding $\mathbb R^m\to X$. An *open chart box* is the image under
such an embedding of the open unit ball in the maximum norm.

Let $\mathcal I$ consist of the isotopies $H_t$ starting at the identity.
Each $H_t$ is a homeomorphism, and $H_t(x)$ and $H_t^{-1}(x)$ are
continuous in $(t,x)\in [0,1]\times X$. Give $\mathcal I$ the topology
of uniform convergence of both these maps.

For any countable family of continuous maps $f_i\colon X\to X$, the
following condition holds on a dense subset of $\mathcal I$. For every
$i$ and every $\varepsilon>0$ the set
$$
\{x\in X:H_1(x)=f_i(x)\}
$$
is covered by finitely many pairwise disjoint open chart boxes of
diameter less than $\varepsilon$.

## Proof

If $X$ is empty, the empty cover suffices. Otherwise we show that each
individual condition on the size of the boxes is open and dense, then
apply Baire's theorem.

*Completeness.* Give $\mathcal I$ the maximum of the two uniform
metrics on forward and inverse evaluation. This is the restriction of
the product metric on two copies of the space of continuous maps from
$[0,1]\times X$ to $X$. The latter space is complete since $X$ is
complete and uniform limits preserve continuity. The equations
$$
H_0(x)=x,\qquad H_t(G_t(x))=x,\qquad G_t(H_t(x))=x
$$
define a closed subspace of this product, since evaluation is jointly
continuous. This subspace is precisely $\mathcal I$ with $G_t=H_t^{-1}$.

*Clearing boundaries.* Fix a comparison map $f$ and a positive bound
$\varepsilon$. Having all coincidences in a given open set is an open
condition on $H$. On the compact complement, if nonempty, the distance
between $H_1(x)$ and $f(x)$ has a positive minimum. In particular the
existence of a cover by disjoint open boxes of diameter less than
$\varepsilon$ is an open condition.

In any nonempty open family of isotopies, choose one whose endpoint
avoids $f$ on a prescribed finite collection of chart box boundaries.
Indeed, starting with $H$ in that family, apply the
[boundary argument for chart boxes](manifold-small-isotopy-boxes.md)
with target $H_1^{-1}\circ f$. This gives an arbitrarily small isotopy
$J$ such that $H_1J_1(x)\ne f(x)$ on those boundaries. The isotopy
$H_tJ_t$ is arbitrarily close to $H_t$ by uniform continuity. Its
inverse $J_t^{-1}H_t^{-1}$ is close to $H_t^{-1}$ since $J_t^{-1}$
has the same displacement bound as $J_t$.

*Separating coincidences.* Take the boundaries of a finite cover by
open chart boxes. Assign each coincidence of the resulting endpoint
with $f$ to its first containing box. Since the coincidences miss the
boundaries, the assignment is locally constant on this compact set.
Its pieces are compact and lie in disjoint open regions obtained by
removing the closures of all preceding boxes from each box.

In each region take a sufficiently fine regular grid in the corresponding
coordinates. The closed cubes meeting the compact piece form a finite
family contained in that region. Their images have diameter less than
$\varepsilon$ by uniform continuity on the original closed box. Their
union contains a neighbourhood of the piece, since the grid is locally
finite and all cubes meeting the piece were included.

Within the original open family, keep all coincidences in the interior
of the union of these closed boxes. This still leaves a nonempty open
family. Clear the boundaries of the new boxes there. All coincidences
now lie in the disjoint open boxes, each of which can be parametrised
by the unit ball by translation and scaling. This proves density.

Apply Baire's theorem to these open dense sets for every $f_i$ and
every bound $1/n$ with $n$ a positive integer. Their intersection is
dense and gives all the required covers. $\blacksquare$
