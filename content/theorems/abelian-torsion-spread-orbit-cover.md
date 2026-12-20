---
name: Covering an orbit by translates of an open neighbourhood
kind: general
concerns:
  properties: [abelian-homeomorphism-group, torsion-homeomorphism-group, countable-spread]
status: lean
lean: TopologyByExample.OrbitRestrictions.cover_orbit
---
## Statement

Suppose $X$ has [countable spread](../properties/countable-spread.md)
and its homeomorphism group is
[abelian](../properties/abelian-homeomorphism-group.md) and
[torsion](../properties/torsion-homeomorphism-group.md).
For each open neighbourhood $B$ of a point $p$, there are countably
many homeomorphisms $t$ for which the sets $t^{-1}[B]$ cover the orbit
of $p$.

## Proof

Choose a maximal family of pairs of homeomorphisms $(g_i,t_i)$ with
$$
t_i(g_j(p))\in B\quad\Longleftrightarrow\quad i=j.
$$
Such a family exists by Zorn's lemma, since unions of chains preserve
the condition. The sets $t_i^{-1}[B]$ isolate the points $g_i(p)$ from
one another, so the family is countable by countable spread.

Let $H$ consist of the identity, the $t_i$, and all maps obtained
from these by repeatedly replacing $t$ by $t\circ g_i$. This is still
a countable family. Call a homeomorphism $f$ exceptional if
$t(f(p))\notin B$ for every $t\in H$.

If $f,g$ are exceptional, then so is $g\circ f$. Otherwise choose
$t\in H$ with $t(g(f(p)))\in B$ and adjoin the pair $(f,t\circ g)$.
Each $t_i$ takes $f(p)$ outside $B$ since $f$ is exceptional. Conversely,
$$
t(g(g_i(p)))=t(g_i(g(p)))\notin B
$$
since $t\circ g_i\in H$ and $g$ is exceptional. This contradicts
maximality.

An exceptional homeomorphism would therefore have all its positive
powers exceptional. One of these powers is the identity, which is
not exceptional since $p\in B$. Hence the sets $t^{-1}[B]$ for
$t\in H$ cover the orbit. $\blacksquare$
