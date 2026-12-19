---
name: Single selections in games for open covers, $\omega$-covers and $k$-covers
kind: general
concerns:
  properties: [rothberger, omega-rothberger, k-rothberger, strategically-menger, strategically-k-menger, strategically-rothberger, strategically-k-rothberger]
status: lean
lean: TopologyByExample.CoverGames.strategic_one_of_target_selection
---
## Statement

Fix one type of cover of $X$ and suppose the corresponding selection
principle holds.

* For nonempty open covers assume [Rothberger](../properties/rothberger.md).
* For $\omega$-covers assume [$\omega$-Rothberger](../properties/omega-rothberger.md).
* For $k$-covers assume [$k$-Rothberger](../properties/k-rothberger.md).

In each inning the first player presents a cover of this type and
the second player selects finitely many members. The second player
wins if the selected sets together form a cover of the same type.

If the second player has a winning strategy, the second player also
has a winning strategy when required to select exactly one member
each inning.

## Proof

The selection principle gives
[adaptive selections](adaptive-target-cover-selection.md)
from countable covers of the chosen type. The
[strategy theorem](adaptive-compression.md) now applies.
$\blacksquare$
