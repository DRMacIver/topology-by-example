---
name: The completion distance is the limit of representative distances
kind: general
status: lean
lean: TopologyByExample.CauchySequenceCompletion.distance_limit
references:
  - {source: steen-seebach-2e, locator: 'Example 137, p. 154'}
---
## Statement

For Cauchy sequences $(x_n)$ and $(y_n)$ in a metric space, their coordinate
distances converge to the distance between their classes in the
[Cauchy completion](cauchy-sequence-completion.md):
$$d(x_n,y_n)\longrightarrow d^*([(x_n)],[(y_n)]).$$

## Proof

Map both sequences isometrically into a metric completion. They converge
there, so continuity of distance gives convergence of their coordinate
distances to the distance between the two limits. The isometric identification
of the sequence quotient with the completion identifies this last distance
with $d^*([(x_n)],[(y_n)])$.
$\blacksquare$
