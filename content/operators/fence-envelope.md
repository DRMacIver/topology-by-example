---
name: Fence envelope
arity: 1
lean: "TopologyByExample.FenceEnvelope {arg1}"
notation: 'E({arg1})'
phrase: "the fence envelope of {arg1}"
---
## Definition

Write $X^*$ and $\mathbb N^*$ for the
[one-point compactifications](one-point-compactification.md) of a space
$X$ and of the discrete space $\mathbb N$, respectively. The **fence
envelope** $E(X)$ has underlying set
$$
(\mathbb N\times X^*)\cup(\{\infty\}\times X).
$$
Call $\{n\}\times X^*$ column $n$ and $\{\infty\}\times X$ the limit column.
The second coordinate is the label.

A subset $U$ is open exactly when it satisfies the following four conditions.

* For each $n\in\mathbb N$, the set $\{z:(n,z)\in U\}$ is open in $X^*$.
* The trace $U\cap(\mathbb N^*\times X)$ is open in the product $\mathbb N^*\times X$.
* If $(n,z)\in U$ and $n\in\mathbb N$ is even, then $(n+1,z)\in U$
  and, when $n>0$, also $(n-1,z)\in U$.
* If $U$ meets column zero, it contains that whole column.

All four conditions hold for the empty set and the whole space and pass
to arbitrary unions and finite intersections. The third condition gives
the alternating order of a fence along each label. A homeomorphism
$X\to Y$ extends to the one-point compactifications by fixing $\infty$.
Applying this extension to the labels preserves all four conditions in
both directions.

## Notes

The indiscrete column zero forces continuous real functions to take the
same value on every label. The fence carries this equality to the other
columns, making $E(X)$ [strongly connected](../theorems/fence-envelope-strongly-connected.md).

The [limit column](../theorems/fence-envelope-closed-subspace.md) is a
closed copy of $X$. The envelope has each of
[local relative compactness](../theorems/fence-envelope-locally-relatively-compact.md)
and [countable metacompactness](../theorems/fence-envelope-countably-metacompact.md)
exactly when $X$ does.
