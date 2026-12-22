---
name: Local relative compactness in strongly Choquet Menger paracompact spaces with open orbits
kind: implication
hypotheses: [strongly-choquet, paracompact, open-orbits, menger]
conclusion: locally-relatively-compact
status: lean
lean: TopologyByExample.CoverGames.local_of_choquet_paracompact
---
## Statement

Every [strongly Choquet](../properties/strongly-choquet.md)
[Menger](../properties/menger.md) [paracompact](../properties/paracompact.md) space
with [open orbits](../properties/open-orbits.md) is
[locally relatively compact](../properties/locally-relatively-compact.md).

## Proof

Fix $x\in X$. By the [selection theorem](choquet-open-selection-region.md)
the orbit of $x$ contains a nonempty open set $W$ such that each open
cover of $X$ admits a finite subfamily whose union has closure containing
$\overline W$. Thus $\overline W$ is [compact](paracompact-compact-finite-closures.md).

Choose $y\in W$ and a homeomorphism carrying $y$ to $x$.
The image of $W$ is an open neighbourhood of $x$ with compact closure,
since its closure is the image of $\overline W$. $\blacksquare$
