---
name: 'A necessary condition for complete normality of quotient fans'
kind: transfer
operator: knaster-quotient
clauses:
  - [~result.completely-normal, arg1.perfectly-normal]
status: lean
lean: TopologyByExample.KnasterQuotient.perfect_of_completelyNormal
---
## Statement

If the [Knaster–Kuratowski quotient fan](../operators/knaster-quotient.md)
over $X$ is completely normal, then $X$ is perfectly normal.

## Proof

Complete normality passes to the open product $X\times(K\setminus\{p\})$.
The punctured fan is metrizable and nondiscrete. Indeed, an isolated
point there would be isolated in the full fan since the punctured fan
is open, contradicting connectedness of the nontrivial T₁ fan.
The [first-countable case of Katětov’s product theorem](product-first-countable-not-completely-normal.md)
now gives perfect normality of $X$. $\blacksquare$
