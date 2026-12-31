---
name: 'The square contains an uncountable discrete subspace'
order: 4
status: lean
lean: TopologyByExample.SplitLuzin.example_spread
---
## Statement

Let $X$ be the [split Luzin subgroup](../index.md).
The square of $X$ fails to have
[countable spread](../../../properties/countable-spread.md).

## Proof

Take the uncountable set of ordered pairs $(s^-,s^+)$, one for
each $s\in H$. For a fixed $s$ let $L_s$ be the
[clopen cut](../totally-separated.md) just after $s^-$. The rectangle
$L_s\times(X\setminus L_s)$ contains exactly the pair indexed by $s$. $\blacksquare$
