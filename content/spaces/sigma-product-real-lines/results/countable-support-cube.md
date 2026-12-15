---
name: A closed countably compact noncompact cube
order: 1
status: lean
lean: TopologyByExample.PointGames.sigma_cube_properties
---
## Statement

In the [$\Sigma$-product of real lines](../index.md) the set $B$ of
vectors with every coordinate in $[0,1]$ is closed and
[countably compact](../../../properties/countably-compact.md), but
not [compact](../../../properties/compact.md). This holds with any
uncountable index set $\Gamma$ in place of $\mathbb R$.

## Proof

Each coordinate condition is closed, so $B$ is closed. Given a
sequence in $B$, let $J$ be the union of its supports, a countable
set. The vectors of $B$ that vanish off $J$ form a copy of the compact
cube $[0,1]^J$. Thus the sequence has a cluster point in $B$.

The open sets $\{x:x(i)<1\}$ for $i\in\Gamma$ cover $B$, since every
vector vanishes somewhere. For any finite set $F$ of indices, the
characteristic function of $F$ lies in $B$ and avoids all the open
sets indexed by $F$. $\blacksquare$
