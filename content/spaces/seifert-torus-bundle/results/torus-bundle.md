---
name: Local product with a six-torus
order: 1
status: lean
lean: TopologyByExample.SeifertTorus.torus_bundle
---
## Statement

There is a continuous surjection $p\colon X\to M$ such that every
$x\in M$ has an open neighbourhood $B$ and a homeomorphism
$$
h\colon p^{-1}(B)\longrightarrow B\times(\mathbb R/\mathbb Z)^6
$$
with $\operatorname{pr}_1\circ h=p$ on $p^{-1}(B)$.

## Proof

The map $U\times V\to M$ given by projection to $U$ followed by
the covering map is a continuous surjection constant on the orbits.
It induces $p$.

Delete coordinate zero in $V$. The omitted coordinate is the
negative sum of the other six, so this identifies $V$ linearly with
$\mathbb R^6$ and $L$ with $\mathbb Z^6$. Reduction modulo one in
these coordinates is an open continuous surjection $r$ from $V$
to $(\mathbb R/\mathbb Z)^6$. Its fibres are the translates of $L$.

Take an evenly covered open neighbourhood $B$ of $x$ and one of
its sheets $S$ in $U$. The map $q$ is open because saturating an
open set takes the union of its images under homeomorphisms. Its
restriction to $S\times V$ maps onto $p^{-1}(B)$, since the group
of covering transformations acts transitively on the lifts of each
base point. Two points of $S\times V$ have the same image precisely
when their $S$-coordinates agree and their $V$-coordinates differ
by an element of $L$. Indeed, the covering is injective on $S$, and
a covering transformation fixing a point of $U$ is the identity.

The product of the homeomorphism $S\to B$ and $r$ is an open
continuous surjection with exactly these fibres. The two quotient
maps from $S\times V$ therefore induce the required homeomorphism
over $B$. $\blacksquare$
