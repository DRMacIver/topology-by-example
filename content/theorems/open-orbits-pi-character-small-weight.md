---
name: Cardinality of Hausdorff spaces with open orbits and countable π-character
kind: implication
hypotheses: [t2, countable-pi-character, open-orbits, weight-at-most-c]
conclusion: cardinality-at-most-c
status: lean
lean: TopologyByExample.OpenOrbitsSpace.card_bound
---
## Statement

Every Hausdorff space with [open homeomorphism orbits](../properties/open-orbits.md),
[countable $\pi$-character](../properties/countable-pi-character.md) and
[weight at most $\mathfrak c$](../properties/weight-at-most-c.md) has
[cardinality at most $\mathfrak c$](../properties/cardinality-at-most-c.md).

## Proof

Choose a dense set $D$ of size at most $\mathfrak c$ by taking one point
in each nonempty member of a base of size at most $\mathfrak c$.
Every orbit meets $D$, so it suffices to bound the size of one orbit.

Fix $x$ and a countable local $\pi$-base $\mathcal B$ at $x$. For each
$y$ in its orbit choose a homeomorphism $h_y$ taking $x$ to $y$, and
choose $d_y(B)\in D\cap h_y[B]$ for every $B\in\mathcal B$. For distinct
$y,z$ take disjoint open neighbourhoods $U,V$ of $y,z$ respectively.
Some $B\in\mathcal B$ lies in $h_y^{-1}[U]\cap h_z^{-1}[V]$. Thus
$d_y(B)\ne d_z(B)$. This embeds the orbit into $D^{\mathcal B}$, of size
at most $\mathfrak c^{\aleph_0}=\mathfrak c$. $\blacksquare$
