---
name: Homogeneous totally separated spaces with a compact-open topological homeomorphism group are locally compact
kind: implication
hypotheses: [totally-separated, homogeneous, compact-open-homeo-group]
conclusion: locally-compact
status: lean
lean: TopologyByExample.HomeoGroups.locallyCompact_of_totallySeparated_homogeneous_compactOpenHomeoGroup
---
## Statement

Every [homogeneous](../properties/homogeneous.md) [totally separated](../properties/totally-separated.md)
space with a [compact-open topological homeomorphism group](../properties/compact-open-homeo-group.md)
is [locally compact](../properties/locally-compact.md).

## Proof

The empty space is locally compact, so let the space $X$ be nonempty and suppose it is not
locally compact. A homogeneous Hausdorff space that is not locally compact is nowhere locally
compact, so no compact set $K$ contains a nonempty open set; by homogeneity, every open set $V$
contains a point outside any given compact set $K$, and that point lies in the orbit of any
fixed point $x$.

In a totally separated space a clopen neighbourhood of a point can be chosen to miss any
compact set not containing that point. This allows small modifications of homeomorphisms: given
a compact set $K$, an open set $V$ and points $a, b \in V$ outside $K$, there is a homeomorphism
taking $a$ to $b$ that fixes $K$ pointwise and maps $a$ inside $V$, obtained by swapping two
disjoint clopen sets.

Suppose inversion is continuous in the compact-open topology. Take $z \ne x$ in the orbit of
$x$ and disjoint open sets $U \ni x$ and $W \ni z$. Continuity of inversion at the identity
gives compact sets $K_i$ and open sets $V_i$ such that every homeomorphism $h$ with
$h(K_i) \subseteq V_i$ for all $i$ satisfies $h^{-1}(x) \in U$. A first swap $f$ moves $x$ out
of $K = \bigcup K_i$ while respecting these tests. A second swap $g$ fixes $f(K)$ and sends a
point $f(w)$, with $w \in W$ chosen outside $K \cup \{f^{-1}(x)\}$, to $x$. Then $g \circ f$
passes all the tests, yet $(g \circ f)^{-1}(x) = w \notin U$, a contradiction.
$\blacksquare$
