---
name: Cardinality of Hausdorff spaces with open homeomorphism orbits and countable $\pi$-character
kind: implication
hypotheses: [countable-pi-character, t2, open-orbits, density-at-most-c]
conclusion: cardinality-at-most-c
status: lean
lean: TopologyByExample.OrbitIntersections.hausdorff_open
---
## Statement

Every [Hausdorff](../properties/t2.md) space with
[open homeomorphism orbits](../properties/open-orbits.md),
[countable $\pi$-character](../properties/countable-pi-character.md) and
[density at most the continuum](../properties/density-at-most-c.md)
has [cardinality at most the continuum](../properties/cardinality-at-most-c.md).

## Proof

Fix a dense set $D$ of size at most $\mathfrak c$. To bound one orbit,
choose a point $x$ in it and enumerate a local $\pi$-base
$B_0,B_1,\ldots$ at $x$, repeating members if necessary. For each $y$
in this orbit choose a homeomorphism $h_y$ sending $x$ to $y$. Assign
to $y$ a sequence whose $k$th entry lies in $D\cap h_y[B_k]$.
This is possible because each $h_y[B_k]$ is nonempty and open.

For distinct $y,z$ in the orbit, choose disjoint open neighbourhoods
$U$ of $y$ and $V$ of $z$. The open neighbourhood
$h_y^{-1}(U)\cap h_z^{-1}(V)$ of $x$ contains some $B_k$. The $k$th
entries of the sequences for $y$ and $z$ thus lie in disjoint sets.
Hence each sequence represents at most one point of this orbit.

There are at most $\mathfrak c^{\aleph_0}=\mathfrak c$ sequences, so
each orbit has size at most $\mathfrak c$.
Since every orbit is nonempty and open, every orbit meets $D$. The
orbits partition $X$, so there are at most $\mathfrak c$ of them and
their union has size at most $\mathfrak c$. $\blacksquare$
