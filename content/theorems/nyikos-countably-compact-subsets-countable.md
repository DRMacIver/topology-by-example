---
name: Countably compact subsets of Nyikos’s space are countable
kind: general
status: lean
lean: TopologyByExample.NyikosDowker.physical_countable_of_countablyCompact
concerns:
  properties: [countably-compact]
  spaces: [nyikos-diamond-dowker]
---
## Statement

Carry out [Nyikos’s construction](../spaces/nyikos-diamond-dowker/index.md)
on $\omega_1\times\mathbb N$ with any
[delayed enumeration](diamond-delayed-strip-enumeration.md) of the
countable subsets and any
[guessing ladder system](diamond-guessing-ladders.md).
Every [countably compact](../properties/countably-compact.md) subset of
the resulting space is countable.

## Proof

Let $A$ be countably compact. The
[compact clopen neighbourhood construction](../spaces/nyikos-diamond-dowker/results/compact-clopen-bases.md)
and the ladder closure argument use only the two systems once supplied.
The sets $V_r(x)$ give a countable clopen base at each $x$. Of two distinct
points choose the one in the earlier block, or either if the blocks agree.
Its $V_0$ meets its own block only at its centre and misses all later
blocks. This clopen set and its complement separate the two points.
Thus the space is first countable and Hausdorff. Hence it is
[Fréchet–Urysohn](first-countable-implies-frechet-urysohn.md),
[sequential](frechet-urysohn-implies-sequential.md) and therefore
[strongly KC](t2-sequential-implies-strongly-kc.md). In particular $A$ is
closed.

For $k\in\mathbb N$ let $H_k$ consist of the points of height less than
$k$. This set is open, since the basic neighbourhoods at a point of
height $q$ use only points of height at most $q$. The $H_k$ form an
increasing countable cover, so $A\subseteq H_k$ for some $k$.

If $A$ were uncountable, its closure would contain an
[upper-right rectangle](../spaces/nyikos-diamond-dowker/results/ladder-closure.md),
since some horizontal line meets $A$ in an uncountable set and the
guessing property supplies a whole ladder in that line. Such a rectangle
contains points of arbitrarily large height. This contradicts
$\overline A=A\subseteq H_k$. $\blacksquare$
