---
name: A common region in all regular open neighbourhoods of a point
kind: general
concerns:
  properties: [strategically-rothberger, second-category]
status: lean
lean: TopologyByExample.SatE.exists_region_of_strategicallyRothberger
---
## Statement

In a [strategically Rothberger](../properties/strategically-rothberger.md)
space $X$ of [second category](../properties/second-category.md), some
point $p$ has a nonempty open set $W$ contained in every
[regular open](../properties/semiregular.md) neighbourhood of $p$.

## Proof

Fix a winning strategy for the second player. We first show that after
some finite history there is a nonempty open set $W$ contained in the
closure of every possible next response.

Suppose otherwise. Start with $X$ labelled by the empty history. Inside
each current open set labelled by a history $h$, take a maximal
disjoint family of nonempty open sets each missed by the response
to some next cover after $h$. Label each new set by $h$ extended by
that cover. Their union is dense in the parent, since any nonempty
open gap meets the exterior of some possible response and thus
contains another eligible set.

Each level has dense open union. Since $X$ is of second category,
some point belongs to all these unions. The unique sets containing
it at successive levels have compatible labels, giving a play in
which every response misses this point. This contradiction gives
the desired history and $W$.

If each point had a regular open neighbourhood omitting some point
of $W$, present all these neighbourhoods as the next cover. The
response $U$ satisfies $W\subseteq\overline U$. Since $W$ is open,
$W\subseteq\operatorname{int}\overline U=U$, a contradiction.
$\blacksquare$
