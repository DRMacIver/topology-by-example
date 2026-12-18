---
name: Cardinality of finite-dimensional $T_1$ spaces with open homeomorphism orbits and countable $\pi$-character
kind: implication
hypotheses: [countable-pi-character, t1, finite-dimensional, open-orbits, density-at-most-c]
conclusion: cardinality-at-most-c
status: lean
lean: TopologyByExample.OrbitIntersections.dimension_open
---
## Statement

Every [finite-dimensional](../properties/finite-dimensional.md) [$T_1$](../properties/t1.md) space with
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

Fix a covering dimension bound $n$. If $n+2$ distinct points of the
orbit had the same sequence, label them $y_0,\ldots,y_{n+1}$. Let $U_i$
be the complement of the other $n+1$ selected points. These sets form
an open cover by the $T_1$ property. Shrink the cover to an open cover
$(V_i)$ in which no point lies in more than $n+1$ members. Since $y_i$
belongs only to $U_i$, we still have $y_i\in V_i$.

The intersection of the inverse images $h_{y_i}^{-1}(V_i)$ is an open
neighbourhood of $x$ and therefore contains some $B_k$. The common
$k$th entry of the sequences belongs to all $V_i$, a contradiction.
Hence each sequence represents at most $n+1$ points of this orbit.

There are at most $\mathfrak c^{\aleph_0}=\mathfrak c$ sequences, so
each orbit has size at most $\mathfrak c$.
Since every orbit is nonempty and open, every orbit meets $D$. The
orbits partition $X$, so there are at most $\mathfrak c$ of them and
their union has size at most $\mathfrak c$. $\blacksquare$
