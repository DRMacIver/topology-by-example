---
name: Core-compact, locally pseudometrizable, locally connected spaces are locally path connected
kind: implication
hypotheses: [core-compact, locally-pseudometrizable, locally-connected]
conclusion: locally-path-connected
status: lean
lean: TopologyByExample.CoreCompactSpace.locallyPathConnected_of_locallyPseudoMetrizable
---
## Statement

Every [core-compact](../properties/core-compact.md),
[locally pseudometrizable](../properties/locally-pseudometrizable.md),
[locally connected](../properties/locally-connected.md) space is
[locally path connected](../properties/locally-path-connected.md).

## Proof

Given a neighbourhood of $x$, intersect it with a pseudometrizable
neighbourhood and choose a connected open neighbourhood $U$ of $x$
inside the intersection. The restricted pseudometric induces the
topology of $U$.

For $y\in U$, choose an open $V$ with $y\in V\ll U$.
By [regularity](pseudometrizable-implies-regular.md) of $U$, there is a neighbourhood $C$ of $y$ closed
in $U$ and contained in $V$. Any cover of $C$ by open subsets of $U$
extends to a cover of $U$ by adjoining $U\setminus C$.
All these sets are open in the ambient space, so finitely many
cover $V$. Discarding $U\setminus C$ leaves a finite cover of $C$.

Thus $U$ is [weakly locally compact](../properties/weakly-locally-compact.md). It is also locally connected,
being open, so it is
[locally path connected](pseudometrizable-weakly-locally-compact-locally-connected-implies-locally-path-connected.md).
Its path components are open, and
[connectedness](connected-locally-path-connected-implies-path-connected.md)
makes $U$ a single
path component. Such $U$ form a neighbourhood basis at $x$. $\blacksquare$
