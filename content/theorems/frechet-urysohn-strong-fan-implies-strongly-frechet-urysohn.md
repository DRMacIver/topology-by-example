---
name: Strong Fréchet–Urysohn selection from countable strong fan tightness
kind: implication
hypotheses: [frechet-urysohn, countable-strong-fan-tightness]
conclusion: strongly-frechet-urysohn
status: lean
lean: TopologyByExample.StronglyFrechetUrysohn.of_strongFan
---
## Statement

Every [Fréchet–Urysohn](../properties/frechet-urysohn.md) space with
[countable strong fan tightness](../properties/countable-strong-fan-tightness.md)
is [strongly Fréchet–Urysohn](../properties/strongly-frechet-urysohn.md).

## Proof

Let $A_n$ be decreasing sets with $x\in\bigcap_n\overline{A_n}$.
The [diagonal argument for products](product-frechet-urysohn-strong-fan-tightness-first-countable.md)
gives $b_i\in A_{k(i)}$ such that $b_i\to x$ and $k(i)\to\infty$.
For each $n$ take $i(n)\ge n$ with $k(i(n))\ge n$. Then
$b_{i(n)}\in A_n$ by nesting, and these choices still converge to $x$. $\blacksquare$
