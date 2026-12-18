---
name: Ultrafilter limits are directed under generalisation
status: lean
lean: TopologyByExample.ParityTree.directed_limits
---
## Statement

If an ultrafilter on the parity tree converges to $x$ and $y$, it
converges to some $z$ that belongs to every neighbourhood of $x$
and every neighbourhood of $y$.

## Proof

For a principal ultrafilter take its generating point. Suppose then
that the ultrafilter contains no finite set. Its limits cannot be
isolated links.

For a limit at address $w$, the ultrafilter contains the cone at $w$.
Indeed, this cone becomes an open neighbourhood on adjoining the
finitely many links at its parent or grandparent forced by the opening
rules. Removing those links leaves a member of the ultrafilter.
Consequently the addresses of any two limits are comparable, since
cones on different branches are disjoint.

If the addresses differ, the limit at the shorter address $w$ must be
$q_w$. Both $p_w$ and each $r_w^b$ have neighbourhoods missing any
specified child cone, obtained by starting the tail after that child.
The limit at the longer address belongs to every neighbourhood of
$q_w$, so it serves as $z$.

At one address $w$, every neighbourhood of $q_w$ contains $p_w$ and
both $r_w^b$, and every neighbourhood of $r_w^b$ contains $p_w$. It
remains to consider two distinct parity points $r_w^0,r_w^1$.

Let $U$ be an open neighbourhood of $p_w$. For all sufficiently large
positive $j$, it contains the cone of the $j$-th child with its focal
point removed. For each parity $b$, adjoin to $U$ the point $r_w^b$
and the omitted focal points with $\epsilon(j)=b$ on this tail. The resulting
set is open. Each added focal point has its entire cone present and
the child index is positive, so it forces no further link. The two
enlargements belong to the ultrafilter, and their intersection is $U$.
Thus the ultrafilter converges to $p_w$, as required. $\blacksquare$
