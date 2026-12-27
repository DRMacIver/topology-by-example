---
name: Strong Fréchet–Urysohn selection from regularity and countable compactness
kind: implication
hypotheses: [regular, countably-compact, frechet-urysohn]
conclusion: strongly-frechet-urysohn
status: lean
lean: TopologyByExample.StronglyFrechetUrysohn.of_countablyCompact
---
## Statement

A [regular](../properties/regular.md), [countably compact](../properties/countably-compact.md)
[Fréchet–Urysohn](../properties/frechet-urysohn.md) space is
[strongly Fréchet–Urysohn](../properties/strongly-frechet-urysohn.md).

## Proof

Take decreasing sets $A_n$ with $x\in\bigcap_n\overline{A_n}$.
The [cluster point argument](product-frechet-urysohn-countably-compact-first-countable.md)
produces $u_i\in A_{k(i)}$ with $u_i\to x$ and $k(i)\to\infty$.
Choose $i(n)\ge n$ with $k(i(n))\ge n$ for each $n$. Then
$u_{i(n)}\in A_n$ and $u_{i(n)}\to x$. $\blacksquare$
