---
name: 'Open components in regular locally orderable spaces'
kind: implication
hypotheses: [locally-orderable, regular, open-components]
conclusion: locally-connected
status: lean
lean: TopologyByExample.LocallyOrderableSpace.locallyConnected_of_openComponents
---
## Statement

A [regular](../properties/regular.md)
[locally orderable](../properties/locally-orderable.md) space with
[open components](../properties/open-components.md) is
[locally connected](../properties/locally-connected.md).

## Proof

Local orderability passes to open subspaces. Indeed, at a point $x$
of an open set $U$, take a linearly ordered neighbourhood $V$.
Inside $U\cap V$ choose a closed order interval in $V$ that is a
neighbourhood of $x$ there, allowing $x$ as an endpoint when necessary.
This interval has its order topology and is a neighbourhood of $x$ in $U$.

Each component is therefore regular, connected and locally orderable,
hence [locally connected](locally-orderable-regular-connected-implies-locally-connected.md).
Since the component is open, its connected neighbourhood bases work
in the whole space. $\blacksquare$
