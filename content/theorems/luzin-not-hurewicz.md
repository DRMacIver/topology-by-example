---
name: Luzin subsets of perfect Polish spaces fail the Hurewicz property
kind: general
concerns:
  properties: [hurewicz, metrizable, second-countable]
status: lean
lean: TopologyByExample.IsLuzinSet.not_hurewicz
---
## Statement

Let $X$ be a [Polish](../properties/polish.md) space with
[no isolated points](../properties/has-isolated-point.md). If $L\subseteq X$
is uncountable and meets every meagre subset of $X$ in a countable
set, then $L$ is not [Hurewicz](../properties/hurewicz.md).

## Proof

First, $X\setminus L$ is dense. Indeed, suppose $L$ contains a
nonempty open set $U$. Remove a countable dense subset of $X$ from $U$.
What remains is uncountable by the Baire category theorem and Polish
because it is a $G_\delta$. Hence it contains a copy of Cantor space.
This copy is compact and misses a dense set, so it is nowhere dense in
$X$. It is an uncountable meagre subset of $L$, a contradiction.

Now suppose $L$ has the Hurewicz property. Given a sequence of countable
open covers of $L$, enumerate each one. Enlarge each finite Hurewicz
selection to an initial segment of the enumeration. Every point belongs
to the union of the selected sets in all sufficiently late rounds.
Thus [bounded selections make $L$ meagre in $X$](bounded-covers-meagre.md).
Taking $L$ itself as the meagre set contradicts its uncountability.
$\blacksquare$
