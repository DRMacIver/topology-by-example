---
name: Every fan of fences with Fortissimo endpoints is paracompact
kind: general
concerns: {properties: [paracompact, compact]}
status: lean
lean: TopologyByExample.FortissimoFence.paracompact
---
## Statement

Every [fan of fences](fortissimo-fence.md) is [paracompact](../properties/paracompact.md).

## Proof

Given an open cover, each arm has a finite subcover, since a member
containing its endpoint covers a tail. Every finite level also has a
finite subcover by the cofinite condition at $p$.

Choose finitely many members covering the whole $p$-arm and all levels
with $R(d)\le1$. Let $U$ be their union. The set $B$ of arms with points
outside $U$ is countable. At each finite level only finitely many arms
have such a point, and at the endpoint level there are at most countably
many. In particular $p\notin B$.

Give the arms $i\in B$ distinct integers $e_i\ge2$. Let $N_i$ be the
minimum of $e_i$ and all $R(d)$ for which $(i,d)\notin U$. Thus $N_i\ge2$
and for each $n$ only finitely many $N_i$ are at most $n$.

Keep the original finite selection. For each $i\in B$, intersect the
members of a finite subcover of its arm with the open tail consisting of
$(i,\infty)$ and the $(i,d)$ with $R(d)\ge N_i$. The resulting sets cover
everything outside $U$.

To see local finiteness, take all the arms outside $B$ and just the points
with $L(d)+1<N_i$ on each arm in $B$. This is an open set. It contains
all initial vertices, is upward closed at each finite level, and satisfies
the cofinite and cocountable conditions by the choice of the $N_i$ and
countability of $B$. It misses every selected tail since $R(d)\le L(d)+1$.
Each remaining point belongs to the open tail $R(d)\ge1$ including the
endpoint of a single exceptional arm, which meets only finitely many
members of the refinement. $\blacksquare$
