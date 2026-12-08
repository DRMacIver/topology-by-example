---
name: Every connected separable linearly orderable space embeds in the real line
kind: implication
hypotheses: [connected, linearly-orderable, separable]
conclusion: embeddable-in-real-line
status: lean
lean: TopologyByExample.PolishSpaces.connected_linearlyOrderable_separable_embeddableInRealLine
---
## Statement

Every [connected](../properties/connected.md) [separable](../properties/separable.md)
[linearly orderable](../properties/linearly-orderable.md) space is
[embeddable in the real line](../properties/embeddable-in-real-line.md).

## Proof

If $X$ has at most one point the result is immediate. Otherwise, connectedness of the order topology
implies that the linear order on $X$ is dense and Dedekind complete. Removing any global endpoints
from a countable dense subset yields a nonempty countable dense linear order without endpoints,
which is order-isomorphic to $\mathbb{Q}$ and hence order-embeds densely into $(-1, 1)$. Taking
suprema of lower cuts extends this map to an order-isomorphism from $X$ onto an order-convex subset
of $\mathbb{R}$, which is a homeomorphism onto its image with the subspace topology. $\blacksquare$
