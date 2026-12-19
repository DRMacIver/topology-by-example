---
name: Strongly Choquet paracompact Menger spaces are strategically Menger
kind: implication
hypotheses: [strongly-choquet, paracompact, menger]
conclusion: strategically-menger
status: lean
lean: TopologyByExample.CoverGames.strategic_of_choquet_paracompact
---
## Statement

Every [strongly Choquet](../properties/strongly-choquet.md)
[paracompact](../properties/paracompact.md)
[Menger](../properties/menger.md) space is
[strategically Menger](../properties/strategically-menger.md).

## Proof

In any nonempty closed set take a nonempty
[relatively open part](choquet-relative-selection-region.md) $B$
such that every open cover of the space has a finite subfamily
whose union has closure containing $B$. This closure also contains
$\overline B$, so the [paracompactness criterion](paracompact-compact-finite-closures.md)
makes $\overline B$ compact. Thus every open cover has a finite
subfamily covering $B$.

The space is [Lindelöf](menger-implies-lindelof.md), and locally
finite refinements are point-finite. The
[covering strategy theorem](cover-strategies-from-relative-pieces.md)
now applies. $\blacksquare$
