---
name: Point targets on the interval cylinder over Fortissimo
kind: general
status: lean
lean: TopologyByExample.CoverGames.TargetTransfers.cylinder_point
concerns:
  operators: [product]
  spaces: [fortissimo-aleph-one, unit-interval]
  properties: [2-markov-menger, markov-menger, rothberger]
---
## Statement

Write $F$ for the [Fortissimo space on the countable ordinals](../spaces/fortissimo-aleph-one/index.md)
and $I$ for the [unit interval](../spaces/unit-interval/index.md).
Then $F\times I$ is [2-Markov Menger](../properties/2-markov-menger.md),
fails [Markov Menger](../properties/markov-menger.md) and fails
[Rothberger](../properties/rothberger.md).

## Proof

The interval is compact, so finite selections can cover it in a single
turn. The [2-Markov rule on $F$](../spaces/fortissimo-aleph-one/2-markov-menger.md)
therefore [passes to the product](product-two-markov-factor.md).
A Markov Menger strategy would project to $F$. Each one-turn region
on $F$ is finite, since from an infinite region one can take countably
many isolated points and cover the space by their singletons and the open
complement of the chosen points. No sequence of finite regions covers
$F$, contradicting the [region criterion](markov-product-regions.md).

Rothberger selections would project to $I$. At turn $n$, cover $I$
by intervals of length less than $2^{-n-2}$. Single choices have total
length at most $1/2$, so cannot cover $I$. $\blacksquare$
