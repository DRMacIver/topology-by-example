---
value: true
status: lean
lean: instance
---
The [given order](index.md) is the specialisation order. Indeed all
open sets are upper sets and every principal lower set is closed.
For the latter claim, if the lower set misses $p$, then it is finite,
so its complement meets both chains.

A nonempty directed set containing a maximal point has that point as
its greatest element. Without any maximal point it must be contained
in one chain, since the only common upper bounds of a point of each
chain are maximal. Thus a directed set either has a greatest element
or is cofinal in a chain, in which case its supremum is $p$.

An upper set containing $p$ meets every such cofinal set precisely
when it meets both chains, since it then contains a tail of each.
Directed sets with a greatest element impose no further condition.
This is exactly the [Scott topology](../../properties/scott.md).
$\blacksquare$
