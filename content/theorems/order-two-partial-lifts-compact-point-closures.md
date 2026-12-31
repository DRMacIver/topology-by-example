---
name: 'Partial lifts from compact point closures in dimension at most one'
kind: general
concerns:
  properties: [dim-at-most-one, compact, sequential, semilocally-simply-connected, torsion-free-fundamental-group]
status: lean
lean: TopologyByExample.LiftedGroups.of_point_closures
---
## Statement

Let $X$ have [dimension at most one](../properties/dim-at-most-one.md)
and suppose the closure of every singleton is compact.
Assume each point has an open neighbourhood in which any two paths
with common endpoints are homotopic relative to their endpoints in $X$.

Let $G=\pi_1(X,x)$, and let $q:F(G)\to G$ take the free generator
$[a]$ to $a$. For every finite $S\subseteq G$ there is a function
$\ell:G\to F(G)$ with
$$
q(\ell(a))=a\quad(a\in S),\qquad
\ell(ab)=\ell(a)\ell(b)\quad(a,b,ab\in S).
$$

## Proof

Choose representatives of the elements of $S$ and based homotopies
witnessing their products in $S$. The union $K$ of the images is
a continuous image of a finite disjoint union of intervals and
squares. This domain is compact and sequential.

The [bound for sequential images](dimension-one-bounded-sequential-images.md)
therefore supplies the hypothesis of the
[two shrinkings lemma](dimension-one-two-shrinkings.md) for $K$.
Refine the given path neighbourhoods by finitely many open sets
covering $K$ with no point belonging to more than two.
The [free group label construction](order-two-partial-lifts.md)
now gives the required lifts, since it only needs this refinement
on the chosen loops and homotopies. $\blacksquare$
