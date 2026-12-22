---
name: Linear orders with the fixed-point property have a greatest element
kind: implication
hypotheses: [hereditarily-connected, t0, alexandrov, fixed-point-property]
conclusion: has-generic-point
status: lean
lean: TopologyByExample.ChainSpace.hasGenericPoint_of_fixedPointProperty
---
## Statement

A [hereditarily connected](../properties/hereditarily-connected.md),
[Alexandrov](../properties/alexandrov.md), [T₀](../properties/t0.md) space with the
[fixed-point property](../properties/fixed-point-property.md) has a [generic
point](../properties/has-generic-point.md).

## Proof

The space $X$ [is a linear order whose open sets are the upper
sets](alexandrov-chain-linear-order.md). Its continuous self-maps are the monotone maps. A greatest
element of $X$ lies in every nonempty open set, so it is a generic point. Suppose that $X$ has no
greatest element. We construct a monotone map $f\colon X\to X$ with $f(x)>x$ for all $x$. It has no
fixed point, which contradicts the fixed-point property. If $X$ is empty, the empty map is such a
map.

Well-order the set $X$ by $\prec$. Let $W$ consist of the $a\in X$ such that $b<a$ for every
$b\prec a$. On $W$ the two orders agree, so $W$ is well-ordered by $<$. For each $x$, the
$\prec$-least element $w$ with $w\ge x$ belongs to $W$: if $b\prec w$, then $b<x\le w$. So every
element of $X$ is at most an element of $W$, and, as $X$ has no greatest element, less than some
element of $W$. Let $f(x)$ be the least element of $W$ greater than $x$. If $x\le y$, then $f(y)$
is an element of $W$ greater than $x$, so $f(x)\le f(y)$. $\blacksquare$
