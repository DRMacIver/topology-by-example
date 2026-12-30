---
name: Common fixed points arbitrarily far along an ordered space
kind: general
concerns: {properties: [linearly-orderable, separable, fixed-point-property]}
status: lean
lean: TopologyByExample.ChartGood.family_fixed
---
## Statement

Let $L$ be a nonempty linear order with the
[order topology](../properties/linearly-orderable.md) in which each
nonempty set bounded above has a supremum and every countable set is
bounded above. Let $T$ be [separable](../properties/separable.md).

Suppose that a countable family of continuous maps
$f_i:L\times T\to L$ satisfies the following condition. For every
$i$, $t\in T$ and $b\in L$, the inequality $f_i(x,t)\ge b$ holds on
some final segment of $L$. Then for every $a\in L$ there exists
$x\ge a$ with $f_i(x,t)=x$ for all $i$ and all $t$.

## Proof

Take a countable dense subset $D$ of $T$. It suffices to find a
common fixed point for the countable family of functions
$g=f_i(-,t)$ with $t\in D$, by continuity in the second variable.

Start with $x_0=a$. Having chosen $x_n$, choose $x_{n+1}\ge x_n$
so large that for each $g$ both $g(x_n)\le x_{n+1}$ and
$g(z)\ge x_n$ for every $z\ge x_{n+1}$. This takes only countably
many bounds. Let $x=\sup_n x_n$. Then $x_n\to x$, and passing to the
limit in $g(x_n)\le x_{n+1}$ and $x_n\le g(x_{n+1})$ gives $g(x)=x$. $\blacksquare$
