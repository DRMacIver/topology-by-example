---
name: Homotopy units in locally connected extremally disconnected quasi-sober spaces
kind: implication
hypotheses: [quasi-sober, extremally-disconnected, locally-connected, ~empty-space-property]
conclusion: h-space
status: lean
lean: TopologyByExample.admitsHSpace_of_quasiSober_extremallyDisconnected_locallyConnected
lean_proof: "@TopologyByExample.admitsHSpace_of_quasiSober_extremallyDisconnected_locallyConnected X t h1 h2 h3 (not_isEmpty_iff.mp h4)"
---
## Statement

Every nonempty [quasi-sober](../properties/quasi-sober.md)
[extremally disconnected](../properties/extremally-disconnected.md)
[locally connected](../properties/locally-connected.md) space admits
an [H-space structure](../properties/h-space.md).

## Proof

Choose a connected component $P$. It is closed, and local connectedness
makes it open. Every nonempty relatively open subset of $P$ is open in
the whole space, so its closure is clopen by extremal disconnectedness.
That closure must be all of $P$ by connectedness. Hence $P$ is
irreducible, and quasi-sobriety supplies a
[generic point of this clopen subspace](clopen-generic-point-implies-h-space.md).
$\blacksquare$
