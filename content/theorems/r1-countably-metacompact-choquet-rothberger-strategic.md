---
name: Winning the Rothberger game in countably metacompact strongly Choquet R₁ spaces
kind: implication
hypotheses: [r1, countably-metacompact, strongly-choquet, rothberger]
conclusion: strategically-rothberger
status: lean
lean: TopologyByExample.CoverGames.strategicallyRothberger_of_choquet
---
## Statement

A [countably metacompact](../properties/countably-metacompact.md)
[strongly Choquet](../properties/strongly-choquet.md) [R₁](../properties/r1.md)
space with the [Rothberger property](../properties/rothberger.md)
is [strategically Rothberger](../properties/strategically-rothberger.md).

## Proof

By the [quotient criterion](choquet-rothberger-quotient-criterion.md),
the space is Lindelöf and has scattered Kolmogorov quotient. This
[supplies a winning strategy](scattered-quotient-implies-strategically-rothberger.md).
$\blacksquare$
