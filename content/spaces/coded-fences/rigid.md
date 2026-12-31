---
value: true
status: lean
lean: TopologyByExample.CodedFences.rigid
---
## Proof

A homeomorphism preserves least open neighbourhoods and permutes the
vertices, which are the isolated points. Two distinct vertices are
consecutive on a ray exactly when some least open neighbourhood
contains them both. The unique such neighbourhood belongs to the
edge joining them.

The first vertex of each ray has exactly one neighbour, and each
subsequent vertex has two. If $v_{A,0}$ goes to $v_{B,0}$, induction
therefore forces $v_{A,n}$ to go to $v_{B,n}$ for all $n$. Indeed,
after the first step, one of the two neighbours of $v_{B,n}$ is
already the image of $v_{A,n-1}$, leaving only $v_{B,n+1}$ for
$v_{A,n+1}$. The edges must follow their endpoints.

A leaf at $v_{A,n}$ must now go to a leaf at $v_{B,n}$, since the
vertex and the incident edges already have preimages. Thus
$A\subseteq B$, and applying the same argument to the inverse gives
$B\subseteq A$. Each ray therefore maps to itself and all its points
are fixed. $\blacksquare$
