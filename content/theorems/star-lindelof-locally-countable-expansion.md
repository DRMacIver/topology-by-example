---
name: 'Star-Lindelöf degree and locally countable open expansions'
kind: general
concerns:
  properties: [star-lindelof, countable-extent]
status: lean
lean: TopologyByExample.Cardinals.mk_le_starLindelofDegree_of_markers
---
## Statement

Let $\kappa$ be the least infinite cardinal such that every open
cover of $X$ has a subfamily of size at most $\kappa$ whose union
has full [star](../properties/star-lindelof.md). Suppose $(U_i)_{i\in I}$
is a pairwise disjoint family of open sets and $p_i\in U_i$ for
each $i$. If the set of all $p_i$ is closed and every point of $X$
has a neighbourhood meeting at most countably many $U_i$, then
$|I|\leq\kappa$.

## Proof

To the $U_i$ adjoin all open sets missing the closed set of marked
points and meeting at most countably many $U_i$. The resulting
family covers $X$ by the neighbourhood hypothesis.
Take a subfamily of size at most $\kappa$ whose union has full star.
That union must meet every $U_i$ because $p_i$ belongs to no other
cover member. Each chosen member meets at most countably many $U_i$.
Hence $|I|\leq\kappa\cdot\aleph_0=\kappa$. $\blacksquare$
