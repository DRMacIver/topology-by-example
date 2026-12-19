---
name: A density bound for locally connected spaces with a countable dispersion set and an abelian homeomorphism group
kind: implication
hypotheses: [locally-connected, has-countable-dispersion-set, abelian-homeomorphism-group]
conclusion: density-at-most-c
status: lean
lean: TopologyByExample.DispersionIsolatedCardinal.density_of_abelian
---
## Statement

A [locally connected](../properties/locally-connected.md) space with a
[countable dispersion set](../properties/has-countable-dispersion-set.md)
and an [abelian homeomorphism group](../properties/abelian-homeomorphism-group.md)
has [density at most the continuum](../properties/density-at-most-c.md).

## Proof

Let $D$ be a countable dispersion set. Each open set missing $D$
consists of isolated points. Indeed, each of its points lies in a
connected open neighbourhood inside it, which must be a singleton.
Thus $D$ together with the isolated points is dense.

For an isolated point $x$ outside $D$, the set
$S_x=\overline{\{x\}}\setminus\{x\}$ lies in $D$, since every point
of $S_x$ forms a connected pair with $x$. If $S_x=S_y$ for two
such points, their transposition is a homeomorphism. Indeed, an open
set containing $x$ but missing $y$ misses $S_y=S_x$, so removing $x$
from it leaves an open set. Adjoining $y$ preserves openness, and the
reverse case is symmetric.

At most two such points give the same set, since three would give
noncommuting transpositions. There are at most continuum many subsets
of $D$, giving the bound. $\blacksquare$
