---
name: Strongly Fréchet–Urysohn
aliases: [strongly Fréchet, strongly Frechet-Urysohn, strong Fréchet property]
role: secondary
counted: false
lean: (TopologyByExample.StronglyFrechetUrysohn X)
lean_invariant: TopologyByExample.StronglyFrechetUrysohn.invariant
forms:
  adjective: strongly Fréchet–Urysohn
  predicate: is strongly Fréchet–Urysohn
  negation: is not strongly Fréchet–Urysohn
  plural: are strongly Fréchet–Urysohn
  plural_negation: are not strongly Fréchet–Urysohn
---
## Definition

A space $X$ is **strongly Fréchet–Urysohn** if for every decreasing sequence
$A_0\supseteq A_1\supseteq\cdots$ of subsets of $X$ and each
$x\in\bigcap_n\overline{A_n}$, there are points $a_n\in A_n$ such that
$a_n\to x$.

## Motivation

The [Fréchet–Urysohn property](frechet-urysohn.md) asks for a sequence in
one set. Requiring the sequence to follow shrinking sets is exactly what
is needed for products with first-countable spaces. A strongly Fréchet–Urysohn
space [retains the property](../theorems/product-strongly-frechet-urysohn-first-countable.md)
in such a product. Conversely, if a product is Fréchet–Urysohn and one
factor is not [Alexandrov](alexandrov.md), the other factor
[must be strongly Fréchet–Urysohn](../theorems/product-frechet-urysohn-strong-or-alexandrov.md).

Among Fréchet–Urysohn spaces this property
[implies](../theorems/strongly-frechet-urysohn-implies-alpha-4.md)
and [follows from](../theorems/frechet-urysohn-alpha-4-implies-strongly-frechet-urysohn.md)
[property $\alpha_4$](alpha-4.md). Thus the [sequential fan](../spaces/sequential-fan/index.md)
is Fréchet–Urysohn but [fails this stronger condition](../spaces/sequential-fan/alpha-4.md).
