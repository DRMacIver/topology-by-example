---
name: Partial lifts of fundamental groups under symmetric specialisation
kind: general
concerns:
  properties: [r0, dim-at-most-one, semilocally-simply-connected]
status: lean
lean: TopologyByExample.LiftedGroups.of_r0
---
## Statement

Let $X$ be an [$R_0$](../properties/r0.md) space of
[dimension at most one](../properties/dim-at-most-one.md). Suppose
each point has an open neighbourhood in which any two paths having
the same endpoints are homotopic in $X$ relative to their endpoints.

Fix $x\in X$ and put $G=\pi_1(X,x)$. Let $q:F(G)\to G$ send the
free generator $[a]$ to $a$. For every finite $S\subseteq G$ there
is a function $\ell:G\to F(G)$ with
$$
q(\ell(a))=a\quad(a\in S),\qquad
\ell(ab)=\ell(a)\ell(b)\quad(a,b,ab\in S).
$$

## Proof

Let $K$ be any compact subset of $X$. To apply the
[two shrinkings lemma](dimension-one-two-shrinkings.md), consider a
decreasing family of closed sets $D_F$ indexed by the finite subsets
of $X$, with empty intersection. Put
$$
C=\bigcap_F\bigcap_{V\text{ open},\ D_F\subseteq V}\overline V,\qquad
H=K\cap C.
$$
Here $C$ is closed, so $H$ is compact. The complements of the $D_F$
cover $H$. Taking the union of the indices in a finite subcover gives
an index $M$ with $D_M$ disjoint from $H$.

For $z\in\overline H$, the
[contact argument](dimension-one-bounded-core.md) gives $x\in H$ with
$\overline{\{z\}}\cap\overline{\{x\}}\ne\varnothing$. Indeed, every
point closure is disjoint from some $D_F$, since by symmetry it suffices
to miss the point itself. If the point closures of $x$ and $z$ were
disjoint, we could therefore expand them and a common $D_F$ to open sets
with empty triple intersection. The resulting neighbourhoods of $x$ and
$z$ would have intersection missing $C$. If this held for every $x\in H$,
a finite subcover of $H$ would yield a neighbourhood of $z$ missing $H$.

By symmetry of specialisation, $z$ and the resulting $x$ have the same
open neighbourhoods. Thus $z\notin D_M$, so $D_M$ misses $\overline H$.

It follows that we can refine the given path neighbourhoods by finitely
many open sets covering $K$ with no point in more than two members.
Apply this to the union of the images of loops representing $S$ and of
based homotopies witnessing the indicated products. The
[construction of partial lifts](order-two-partial-lifts.md) uses only
this refinement and the path hypothesis from this point on. The labels
on the sets lift to free group labels with matching increments on each
overlap, and subdivision gives a product invariant under the chosen
homotopies. These products on the representative loops give $\ell$ on
$S$. $\blacksquare$
