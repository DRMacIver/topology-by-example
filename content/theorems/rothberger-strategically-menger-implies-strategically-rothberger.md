---
name: Rothberger spaces with a winning Menger strategy are strategically Rothberger
kind: implication
hypotheses: [strategically-menger, rothberger]
conclusion: strategically-rothberger
status: lean
lean: TopologyByExample.CoverGames.strategic_rothberger_of_strategic_menger
---
## Statement

Every [strategically Menger](../properties/strategically-menger.md)
[Rothberger](../properties/rothberger.md) space is
[strategically Rothberger](../properties/strategically-rothberger.md).

## Proof

In the empty space any legal choices win. Otherwise the Rothberger
property gives [adaptive selection](adaptive-open-cover-selection.md)
from countable open covers. The second player's winning strategy
with finite responses therefore gives a
[winning strategy with single choices](adaptive-compression.md).
$\blacksquare$
