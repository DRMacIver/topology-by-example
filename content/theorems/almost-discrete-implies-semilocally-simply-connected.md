---
name: Almost discrete spaces are semilocally simply connected
kind: implication
hypotheses: [almost-discrete]
conclusion: semilocally-simply-connected
status: lean
lean: TopologyByExample.LocalHomotopy.semiSimple_of_almost
---
## Statement

Every almost discrete space is semilocally simply connected.

## Proof

Let $z$ be the only nonisolated point. If $z$ does not belong to the
closure of a singleton, that singleton is clopen. Indeed, every other point
outside it except possibly $z$ is isolated. A nonconstant loop therefore
avoids all such singletons, since its image is connected.

The loop lies in the subspace of points whose closures contain $z$.
In this subspace $z$ is a [focal point](../properties/has-focal-point.md),
so the subspace is contractible and hence simply connected. Thus every loop
contracts with its base point fixed. $\blacksquare$
