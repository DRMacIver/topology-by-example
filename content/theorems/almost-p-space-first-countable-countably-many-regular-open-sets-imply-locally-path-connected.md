---
name: Local paths in first countable almost P-spaces of finite cellularity
kind: implication
hypotheses: [almost-p-space, first-countable, countably-many-regular-open-sets]
conclusion: locally-path-connected
status: lean
lean: TopologyByExample.AlmostPSpace.locallyPathConnected
---
## Statement

Every [first countable](../properties/first-countable.md)
[almost P-space](../properties/almost-p-space.md) with
[countably many regular open sets](../properties/countably-many-regular-open-sets.md)
is [locally path connected](../properties/locally-path-connected.md).

## Proof

The space has [finitely many irreducible components](finite-regular-open-algebra.md).
In the [criterion for paths along specializations](specialization-paths-finite-components.md)
take $P=W$ for each nonempty hyperconnected open set $W$.
For $y\in W$ the intersection of all open neighbourhoods of $y$
is the intersection of a countable neighbourhood base. It contains
$y$, so it has nonempty interior by the almost P property. This
interior lies in $W$ and is dense there by hyperconnectedness.
Every point $z$ of the intersection satisfies
$y\in\overline{\{z\}}$, as required. $\blacksquare$
