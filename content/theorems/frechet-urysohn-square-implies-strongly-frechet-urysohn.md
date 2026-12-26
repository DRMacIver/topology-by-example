---
name: Fréchet–Urysohn squares force strong selection
kind: general
concerns: {properties: [frechet-urysohn, strongly-frechet-urysohn]}
status: lean
lean: TopologyByExample.StronglyFrechetUrysohn.of_square
---
## Statement

If $X\times X$ is [Fréchet–Urysohn](../properties/frechet-urysohn.md),
then $X$ is [strongly Fréchet–Urysohn](../properties/strongly-frechet-urysohn.md).

## Proof

By the [product converse](product-frechet-urysohn-strong-or-alexandrov.md)
we need only consider the case of an Alexandrov space. Such a space has
a least neighbourhood at every point and is therefore first countable.
It admits [strict selection](first-countable-implies-strictly-frechet-urysohn.md)
and hence [strong selection](strictly-frechet-urysohn-implies-strongly-frechet-urysohn.md). $\blacksquare$
