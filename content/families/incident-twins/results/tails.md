---
name: 'The old trace and the tails'
order: 1
status: lean
lean: TopologyByExample.IncidentTwins.Graph.local_structure
---
## Statement

The inclusion of $K$ is a closed embedding. The new vertices are
isolated. At $a_i$ the tails $V(a,i,n)$ form a clopen
neighbourhood base.

## Proof

Every open set of $K$ extends to an open set by adjoining all
vertices, and conversely each open trace is open in $K$. Every
subset of the new vertices is open, so $K$ is closed.

The trace of a tail is a clopen singleton. The tail is open by
the neighbourhood rule and refines any open set about the anchor
when $n$ is sufficiently large. For closedness, consider an anchor
$b_j$ outside the tail. If $j\ne i$, the label alone excludes the
tail. Otherwise $b\ne a$. Any incident edge common to $a,b$ has
level equal to the first disagreement of those two codes, so a
larger threshold excludes the tail. $\blacksquare$
