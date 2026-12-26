---
name: 'An eventual strategy from cocountable neighbourhoods'
kind: general
concerns:
  operators: [short-words]
  properties: [strategically-k-rothberger]
status: lean
lean: TopologyByExample.EventualCovers.of_cocountable
---
## Statement

Suppose a point $p\in X$ has only cocountable open neighbourhoods.
The second player can achieve
[eventual coverage of all finite sets](short-words-eventual.md)
while choosing one member each round.

## Proof

Fix for each countable subset of $X$ a sequence containing it,
using $p$ as a filler. At round $n$ choose a member containing $p$
and the first $n$ entries of the sequences for the complements of
all earlier choices. Each of those complements is countable, and the
requirement involves only finitely many points.

If a point is ever missed, it appears in the sequence for that
complement, so every sufficiently late choice includes it. The same
eventual inclusion follows for each finite set. $\blacksquare$
