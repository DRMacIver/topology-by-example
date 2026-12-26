---
name: The tail condition gives a Luzin set
order: 9
when: [t1, perfect, generic]
status: lean
lean: TopologyByExample.MichaelModification.Generic.isLuzin
---
## Statement

Suppose $X$ is $T_1$ with no isolated points. If $L$ is the range of
a sequence satisfying the [tail condition](../index.md), then $L$
is a *Luzin set*. This means that $L$ is uncountable and meets each
[meagre set](../../../properties/second-category.md) in a countable set.

## Proof

For any meagre subset $A$ of $X$ use the one-dimensional tail condition
with the comeagre set $X\setminus A$. The terms in $A$ all occur before
a countable ordinal. Thus $L\cap A$ is countable.

Each singleton in $X$ is closed with empty interior, so a countable
$L$ would itself be meagre. The sequence would then eventually avoid
its entire range. $\blacksquare$
