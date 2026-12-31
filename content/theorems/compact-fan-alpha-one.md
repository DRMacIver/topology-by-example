---
name: 'The $\alpha_1$ property for compact fans over first countable countably compact spaces'
kind: general
concerns:
  properties: [weakly-locally-compact, t2, first-countable, countably-compact, alpha-1]
status: lean
lean: TopologyByExample.OstaszewskiFan.alpha
---
## Statement

Let $X$ be a [first countable](../properties/first-countable.md),
[countably compact](../properties/countably-compact.md)
[Hausdorff](../properties/t2.md) space with
[compact neighbourhoods](../properties/weakly-locally-compact.md).
The [compact fan](compact-fan-quotient.md) over $X$ has property
[$\alpha_1$](../properties/alpha-1.md).

## Proof

Off the apex we have an open first countable cylinder, so the usual
[diagonal argument](first-countable-implies-alpha-1.md) applies.

Every neighbourhood of the apex contains all points of sufficiently
small height, since its complement lies in a compact subset of the
open cylinder. Conversely, a sequence approaching the apex has heights
tending to zero, with height zero assigned to the apex. Indeed, an
infinite subsequence with heights at least $\varepsilon>0$ would have a
further subsequence converging in $X\times[\varepsilon,1]$ by sequential
compactness of $X$. This contradicts uniqueness of limits.

Now let $S_n$ be countably infinite sets converging to the apex. From
$S_n$ take all points of height below $1/(n+1)$. Only finitely many
points of each $S_n$ are lost. The union of the selected sets converges
to the apex, since any neighbourhood contains every selected set from
some index onwards and all but finitely many points of each earlier
set. $\blacksquare$
