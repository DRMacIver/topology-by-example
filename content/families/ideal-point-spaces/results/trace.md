---
name: 'Subspaces from traces of ideals'
order: 8
status: lean
lean: TopologyByExample.IdealPoint.System.closed_embedding
---
## Statement

Suppose $f:D\to E$ is injective. The [extension of $f$](maps.md)
is a closed embedding if and only if
$$
A\in\mathcal I\quad\Longleftrightarrow\quad f[A]\in\mathcal J
\qquad(A\subseteq D).
$$

## Proof

*From the embedding to the ideal.* A set of labels is closed in the extension exactly when it is small.
A closed embedding therefore gives the equivalence.

*From the ideal to the embedding.* If
$B\in\mathcal J$, then $f[f^{-1}(B)]\subseteq B$ gives continuity.
A closed set of labels maps to a closed set by the forward implication.
Every set containing the extra point is closed, so the extension is
a continuous closed injection. $\blacksquare$

In particular, a bijection identifying the two ideals induces a
homeomorphism.
