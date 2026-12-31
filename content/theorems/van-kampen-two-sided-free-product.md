---
name: 'Each two-sided attachment adds a free generator to the fundamental group'
kind: general
concerns:
  properties: [path-connected, simply-connected, abelian-fundamental-group, finitely-generated-fundamental-group]
status: lean
lean: TopologyByExample.LineBridges.TwoSided.Routes.product
---
## Statement

Let $X$ be covered by a path connected open set $U$ and simply
connected open sets $V_i$, $i\in I$. Suppose $V_i\cap V_j\subseteq U$
for $i\ne j$, and that each $V_i\cap U$ is the union of two
disjoint simply connected open sets. At every $r\in U$,
$$
\pi_1(X,r)\cong \pi_1(U,r)*F(I),
$$
where $F(I)$ is the free group on $I$ and $*$ denotes free product.
The inclusion of $U$ corresponds to the first factor. For each
$i$ a generator of the second factor is obtained by crossing from
one side of $V_i\cap U$ to the other through $V_i$ and closing
the path in $U$.

## Proof

Choose a [crossing](van-kampen-two-sided-extensions.md) $c_i$
for each $i$. Choose paths from $r$ to every point of $X$,
staying in $U$ for endpoints there and using the constant path
at $r$. Such paths exist because every $V_i$ is path connected
and meets $U$. Close a path to a loop at $r$ by prepending the
route to its starting point and appending the reverse route
from its endpoint. Write $\ell_i$ for the resulting loop of
$c_i$.

For a homomorphism $f\colon\pi_1(U,r)\to G$, label a path in
$U$ by applying $f$ to the class of its closure by these routes.
This gives a representation because consecutive inverse routes
cancel up to homotopy. All routes in $U$ have label $1$.
By [extension](van-kampen-two-sided-extensions.md) assign arbitrary
group elements $d_i$ to the crossings. Restriction of the extended
representation to loops at $r$ gives a homomorphism on $\pi_1(X,r)$
extending $f$ with $[\ell_i]$ sent to $d_i$.

Conversely, any homomorphism with these values defines a path
representation on $X$ by the same closing procedure. It gives
the specified labels on $U$ and on all $c_i$, so
[uniqueness on loops](van-kampen-two-sided-uniqueness.md) makes
the homomorphism unique. This is the universal property of the
claimed free product. $\blacksquare$
