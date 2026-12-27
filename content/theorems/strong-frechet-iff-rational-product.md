---
name: Testing strong Fréchet–Urysohn selection with the rationals
kind: general
concerns: {properties: [strongly-frechet-urysohn, frechet-urysohn], spaces: [rationals]}
status: lean
lean: TopologyByExample.StronglyFrechetUrysohn.iff_prod_rat
---
## Statement

A space $X$ is [strongly Fréchet–Urysohn](../properties/strongly-frechet-urysohn.md)
if and only if its [product](../operators/product.md) with the
[rationals](../spaces/rationals/index.md) is
[Fréchet–Urysohn](../properties/frechet-urysohn.md).

## Proof

If $X$ is strongly Fréchet–Urysohn, then so is $X\times\mathbb Q$ by the
[product theorem for a first-countable factor](product-strongly-frechet-urysohn-first-countable.md).
In particular the product is [Fréchet–Urysohn](strongly-frechet-urysohn-implies-frechet-urysohn.md).

Conversely, suppose $X\times\mathbb Q$ is Fréchet–Urysohn. By the
[product dichotomy](product-frechet-urysohn-strong-or-alexandrov.md),
either $X$ is strongly Fréchet–Urysohn or $\mathbb Q$ is Alexandrov.
The second alternative would make $\mathbb Q$
[discrete](alexandrov-t1-implies-discrete.md), since it is $T_1$.
But $\mathbb Q$ has [no isolated points](../spaces/rationals/has-isolated-point.md).
$\blacksquare$
