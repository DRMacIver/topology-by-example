---
name: Homogeneous Noetherian spaces are extremally disconnected
kind: implication
hypotheses: [homogeneous, noetherian]
conclusion: extremally-disconnected
status: lean
lean: TopologyByExample.homogeneous_noetherian_extremallyDisconnected
---
## Statement

Every [homogeneous](../properties/homogeneous.md) [Noetherian](../properties/noetherian.md) space is [extremally disconnected](../properties/extremally-disconnected.md).

## Proof

A Noetherian space has finitely many irreducible components, each closed, and every autohomeomorphism permutes them. Suppose two distinct irreducible components met at a point $p$. By homogeneity every point of the space then lies in at least two distinct irreducible components. Then any irreducible component $C$ is covered by the finitely many other irreducible components, and since $C$ is irreducible it lies in one of them, which contradicts maximality. So the irreducible components are pairwise disjoint, and being finitely many closed sets they are clopen.

For an open set $U$, the closure of $U$ is the union of the irreducible components that meet $U$, since a nonempty open subset of an irreducible set is dense in it. This union of clopen sets is open, so the closure of every open set is open. $\blacksquare$
