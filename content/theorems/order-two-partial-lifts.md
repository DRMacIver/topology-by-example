---
name: Partial lifts of fundamental groups through a free group in dimension at most one
kind: general
concerns:
  properties: [dim-at-most-one, compact, countably-compact, semilocally-simply-connected]
status: lean
lean: TopologyByExample.LiftedGroups.of_compact_points
---
## Statement

Let $X$ have [dimension at most one](../properties/dim-at-most-one.md).
Suppose each point has compact closure and each closed
[countably compact](../properties/countably-compact.md) subset is compact.
Suppose also that each point has an open neighbourhood in which any
two paths with common endpoints are homotopic relative to their
endpoints in $X$.

For every $x\in X$, the group $G=\pi_1(X,x)$ admits **partial lifts**
through the free group $F(G)$ on its underlying set. That is, if
$q:F(G)\to G$ takes each generator $[a]$ to $a$, then for every
finite $S\subseteq G$ there is a function $\ell:G\to F(G)$ satisfying
$$
q(\ell(a))=a\quad(a\in S),\qquad
\ell(ab)=\ell(a)\ell(b)\quad(a,b,ab\in S).
$$

## Proof

Use the convention that $ab$ traverses $b$ first. Choose loops $p_a$
representing the members of $S$, and for each $a,b,ab\in S$ a based
homotopy from $p_{ab}$ to the concatenation of $p_b$ and $p_a$.
The images of all these loops and homotopies have compact union $K$.
As in the [compact support argument](order-two-compact-support-torsion.md),
the given neighbourhoods have a finite open refinement $U_i$ covering
$K$ such that no point of $X$ belongs to three members.

Choose paths from $x$ to all points of its path component, taking
the constant path at $x$. Closing a path $p$ with the chosen paths at
its endpoints gives a value $v(p)\in G$. Give paths in other components
value $1$. These values multiply under concatenation and are unchanged
by homotopies fixing endpoints.

In each path component of $U_i$ fix a reference point. For $z\in U_i$
let $g_i(z)$ be the value of a path in $U_i$ from $z$ to the reference
point. The path hypothesis makes this independent of the choice.
For a path $p$ in $U_i$ from $y$ to $z$ we have
$v(p)=g_i(z)^{-1}g_i(y)$.

At each covered point choose a reference index $j$ depending only on
the set of indices covering the point. Lift the label at $z\in U_i$ to
$$
k_i(z)=[g_i(z)g_j(z)^{-1}]\,[g_j(z)].
$$
On the overlap of two distinct sets the reference index is the same
throughout, by the multiplicity bound. For a path in that overlap
the two original increments both equal $v(p)$. Thus the ratio
$g_i g_j^{-1}$ agrees at the endpoints, so its two letters cancel in
$k_i(z)^{-1}k_i(y)$. Both lifted increments are therefore equal.

Subdivide a path in the covered region into pieces in single sets,
and multiply the lifted increments in traversal order, the last on
the left. Subdivision within one set preserves the product by
cancellation. Agreement on overlaps then gives independence of
subdivision by passing to a common refinement. This product projects
to $v(p)$ and respects concatenation.

For a based homotopy supported in $K$, subdivide the square into a fine
rectangular grid with each rectangle mapped into one set. The two
routes across each rectangle have the same product, since both reduce
to the increment between its opposite corners. Comparing across the
grid and using the two constant edges gives equal products on the
homotopic loops. Taking the products for $p_a$ and extending arbitrarily
outside $S$ gives the required function. $\blacksquare$
