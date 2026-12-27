---
name: 'Column bounds for continuous maps'
order: 5
status: lean
lean: TopologyByExample.DelayedRows.Construction.pi_columns
---
## Statement

Let $Y$ be [hereditarily Lindelöf](../../../properties/hereditarily-lindelof.md)
and of [countable $\pi$-character](../../../properties/countable-pi-character.md).
For every continuous $f:Y\to X_C$, the union of the supports of
its values is countable.

## Proof

If a set of rows uses uncountably many columns, then all but
countably many columns take both values on it. Indeed, an
uncountable set of columns omitting the same bit gives a family
of one-term tuples to which the [pattern theorem](patterns.md)
applies. Some row has support reaching its threshold, so the
missing bit must occur.

Let $V$ be the union of the open sets on which $f$ uses countably
many columns. Countably many of these open sets suffice to cover
$V$. Thus $f$ uses countably many columns there. The same holds
on $\overline V$, as each unused column is continuously zero there.

If $x\in Y\setminus\overline V$, keep the members of a countable
local $\pi$-base at $x$ contained in this open complement. They
still form a local $\pi$-base. On each member the image uses
uncountably many columns. A single column therefore takes both
values on the image of every member. The open neighbourhood of
$x$ requiring agreement with $f(x)$ there contains none of these
members, a contradiction. $\blacksquare$
