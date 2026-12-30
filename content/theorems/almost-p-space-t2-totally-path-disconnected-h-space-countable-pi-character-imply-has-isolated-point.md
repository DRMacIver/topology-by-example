---
name: Countable π-character gives an isolated point in totally path disconnected Hausdorff almost P-spaces with an H-space structure
kind: implication
hypotheses: [t2, totally-path-disconnected, h-space, countable-pi-character, almost-p-space]
conclusion: has-isolated-point
status: lean
lean: TopologyByExample.AlmostPSpace.isolated_of_pi_unit
---
## Statement

A [Hausdorff](../properties/t2.md)
[almost P-space](../properties/almost-p-space.md) that is
[totally path disconnected](../properties/totally-path-disconnected.md),
admits an [H-space structure](../properties/h-space.md), and has
[countable π-character](../properties/countable-pi-character.md)
has an [isolated point](../properties/has-isolated-point.md).

## Proof

Let $e$ be a point at which
[every Lindelöf subspace whose closure contains $e$ contains $e$](almost-p-space-h-space-lindelof-closures.md).
Suppose $e$ is not isolated. Choose a countable local
$\pi$-base at $e$ and pick one point different from $e$ in each
member. Each neighbourhood of $e$ contains one of the chosen points. This gives a countable, hence Lindelöf,
subspace missing $e$ with $e$ in its closure, a contradiction. $\blacksquare$
