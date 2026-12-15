---
name: Real topological vector spaces are locally arc connected
kind: implication
hypotheses: [real-tvs-topology]
conclusion: locally-arc-connected
status: lean
lean: TopologyByExample.locallyInjectivelyPathConnected_of_vector
---
## Statement

Every [real topological vector space](../properties/real-tvs-topology.md)
is [locally arc connected](../properties/locally-arc-connected.md).

## Proof

The [open balanced neighbourhoods](real-tvs-topology-implies-locally-contractible.md)
of zero and their translates form a basis. Let $x,y$ be distinct points
of such a neighbourhood $V$ of zero. Choose a basis of their linear span.
Taking linear combinations of the basis vectors gives a continuous
linear injection $f\colon\mathbb R^n\to X$ with image this span.

The set $f^{-1}(V)$ is star convex about zero. Its two points above
$x$ and $y$ can be joined by straight segments through zero, omitting
any segment of length zero. If the segments overlap beyond zero, the
two points lie on the same ray, so the straight segment between them
suffices. In either case the
resulting injective path maps under $f$ to an injective path in $V$.
Translation gives the same conclusion at every point. $\blacksquare$
