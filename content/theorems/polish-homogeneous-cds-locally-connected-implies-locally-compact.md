---
name: Local compactness from homogeneity, local connectedness and a countable dispersion set
kind: implication
hypotheses:
- completely-metrizable
- separable
- locally-connected
- homogeneous
- has-countable-dispersion-set
conclusion: locally-compact
status: lean
lean: TopologyByExample.PolishSpaces.locallyCompact_of_homogeneous_locallyConnected_cds
---
## Statement

A [homogeneous](../properties/homogeneous.md),
[locally connected](../properties/locally-connected.md) Polish space with a
[countable dispersion set](../properties/has-countable-dispersion-set.md)
is [locally compact](../properties/locally-compact.md).

## Proof

Suppose otherwise. Homogeneity makes the space $X$ nowhere locally compact.
In particular $X$ has no isolated points, so the complement of a countable
dispersion set $D$ is dense by the Baire category theorem.

Choose a component $U$, which is open by local connectedness. The dense subspace $U\setminus D$
has at least two points and is totally disconnected. Separate it into two
nonempty relatively clopen sets $A$ and $B$. Their closures in $U$ cover
$U$, so by connectedness they meet. The intersection is contained in $D$.
Being closed in $U$, it is completely metrizable, so as a nonempty countable
Baire space it has an isolated point $x$. Take a connected open neighbourhood
$V$ of $x$ in $U$ meeting the intersection only at $x$. Then $V\setminus\{x\}$
is disconnected, since the two closures cut it into disjoint nonempty closed
sets. Homogeneity gives such a neighbourhood at every point.

Fix a countable base and a countable dense set. For each basic open set and
each pair of dense-set points joinable by a path in it, choose one such
path. These countably many paths cover $X$. Indeed, given $x$ and $V$ as
above, take a basic open neighbourhood of $x$ inside $V$. It contains an
open path-connected neighbourhood of $x$, since completely metrizable
locally connected spaces are locally path connected. This neighbourhood
meets both sides of the separation of $V\setminus\{x\}$, so we can choose
a point of the dense set in each side within the neighbourhood. The chosen
path for this pair in the basic open set must pass through $x$.

Thus $X$ is a countable union of compact sets. One has nonempty interior
by the Baire category theorem, a contradiction. $\blacksquare$
