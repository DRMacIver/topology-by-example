---
name: Noncommuting homeomorphisms of a finite graph
kind: implication
hypotheses: [cw-complex, compact, dim-at-most-one, ~discrete]
conclusion: ~abelian-homeomorphism-group
status: lean
lean: TopologyByExample.FiniteGraphProfile.not_abelian
---
## Statement

A [nondiscrete](../properties/discrete.md) [compact](../properties/compact.md)
[CW-complex](../properties/cw-complex.md) of
[covering dimension at most one](../properties/dim-at-most-one.md)
has a [nonabelian homeomorphism group](../properties/abelian-homeomorphism-group.md).

## Proof

The space is a [finite graph](cw-compact-dim1-implies-finitely-many-orbits.md)
with at least one edge, since a graph of isolated vertices is discrete.
Choose one edge parametrised by $[0,1]$. Let $f$ and $g$ fix the endpoints
and be linear on each half of the interval, sending $1/2$ to $1/4$ and
$3/4$ respectively. These increasing homeomorphisms extend by the identity
on the rest of the graph. They respect the endpoint identifications even
when the chosen edge is a loop. At the midpoint the two compositions give
$g(f(1/2))=3/8$ and $f(g(1/2))=5/8$. $\blacksquare$
