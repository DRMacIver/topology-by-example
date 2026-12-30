---
name: Detecting empty intersections of closed sets by a coordinate map
kind: general
concerns: {properties: [second-countable, countable-extent, countably-paracompact]}
status: lean
lean: TopologyByExample.UltrafilterRows.CommonClosure.residual
---
## Statement

Let $e:X\to Y$ be an injection into a [second countable](../properties/second-countable.md)
space. Suppose that $e$ satisfies the *common closure condition*:
whenever $(A_n)_{n\in\mathbb N}$ is a sequence of countable subsets
of $X$, we have
$$
\bigcap_n\overline{e[A_n]}^{\,Y}\text{ uncountable}
\quad\Longrightarrow\quad
\bigcap_n\overline{A_n}^{\,X}\ne\varnothing .
$$
Then for any sequence of closed sets $F_n$ in $X$ with empty intersection
the set $\bigcap_n\overline{e[F_n]}^{\,Y}$ is countable.

## Proof

For each $n$ choose a countable dense subset of $e[F_n]$ and
let $A_n$ be its preimage. These choices preserve the closures in $Y$,
while $\overline{A_n}^{\,X}\subseteq F_n$. Now use the hypothesis. $\blacksquare$
