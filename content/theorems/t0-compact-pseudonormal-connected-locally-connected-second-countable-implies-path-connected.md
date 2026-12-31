---
name: Compact T₀ pseudonormal connected locally connected second countable spaces are path connected
kind: implication
hypotheses: [t0, compact, pseudonormal, connected, locally-connected, second-countable]
conclusion: path-connected
status: lean
lean: TopologyByExample.t0_compact_pseudonormal_connected_locallyConnected_secondCountable_pathPreconnected
---
## Statement

Every compact [$T_0$](../properties/t0.md) [pseudonormal](../properties/pseudonormal.md) [connected](../properties/connected.md) [locally connected](../properties/locally-connected.md) [second countable](../properties/second-countable.md) space is [path connected](../properties/path-connected.md).

## Proof

If $X$ is empty the conclusion is vacuous. Otherwise, because $X$ is compact, $T_0$, and pseudonormal, every point closure contains a unique closed point, yielding a continuous retraction $r : X \to C$ onto the closed subspace $C$ of closed points such that every $x \in X$ specialises to $r(x)$. As a compact Hausdorff retract of a connected locally connected second countable space, $C$ is a compact connected locally connected metrizable space, hence a Peano continuum and [path connected](hahn-mazurkiewicz.md). Every specialisation $x \rightsquigarrow r(x)$ determines a two-value path from $x$ to $r(x)$, so joining points through $C$ shows that $X$ is path connected. $\blacksquare$
