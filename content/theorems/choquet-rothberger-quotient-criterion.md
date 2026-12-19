---
name: Strong Choquet and Rothberger spaces via scattered quotients
kind: general
concerns:
  properties: [r1, countably-metacompact, strongly-choquet, rothberger, lindelof, scattered]
status: lean
lean: TopologyByExample.choquet_rothberger_iff
---
## Statement

Let $X$ be a [countably metacompact](../properties/countably-metacompact.md)
[R₁](../properties/r1.md) space. It is both
[strongly Choquet](../properties/strongly-choquet.md) and
[Rothberger](../properties/rothberger.md) if and only if it is
[Lindelöf](../properties/lindelof.md) and its
[Kolmogorov quotient](../operators/kolmogorov-quotient.md)
is [scattered](../properties/scattered.md).

## Proof

*Necessity.* The Rothberger property [implies the Menger property](rothberger-implies-menger.md)
and hence [Lindelöfness](menger-implies-lindelof.md).
Together with the strong Choquet strategy and R₁ this gives
[scatteredness of the quotient](choquet-rothberger-scattered-quotient.md).

*Sufficiency.* A scattered quotient gives a
[strong Choquet strategy](scattered-quotient-implies-strongly-choquet.md).
With Lindelöfness and countable metacompactness it also gives a
[Rothberger strategy](scattered-quotient-implies-strategically-rothberger.md),
which [implies the Rothberger property](strategically-rothberger-implies-rothberger.md).
$\blacksquare$
