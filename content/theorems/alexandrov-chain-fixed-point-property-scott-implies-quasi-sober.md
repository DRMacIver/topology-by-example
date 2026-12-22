---
name: The fixed-point property and the Scott topology on a linear order give quasi-sobriety
kind: implication
hypotheses: [hereditarily-connected, t0, alexandrov, fixed-point-property, scott]
conclusion: quasi-sober
status: lean
lean: TopologyByExample.ChainSpace.quasiSober
---
## Statement

A [hereditarily connected](../properties/hereditarily-connected.md),
[Alexandrov](../properties/alexandrov.md), [T₀](../properties/t0.md) space with the
[fixed-point property](../properties/fixed-point-property.md) and the [Scott
topology](../properties/scott.md) is [quasi-sober](../properties/quasi-sober.md).

## Proof

The space $X$ [is a linear order whose open sets are the upper
sets](alexandrov-chain-linear-order.md). Its continuous self-maps are the monotone maps. Let
$C$ be an irreducible closed set, that is, a nonempty lower set. If $C$ has a greatest element
$m$, then $C=\overline{\{m\}}$. Suppose that it has none. We construct a monotone map without
fixed points.

*The complement of $C$ has no least element.* Suppose that $x$ is one. It is not the least
element of $X$, so it has an immediate predecessor $p$, because [every element other than a
least one has an immediate predecessor](alexandrov-chain-scott-iff-predecessors.md). Then
$p\in C$, and nothing in $C$ is greater than $p$, a contradiction.

*A linear order $A$ without a greatest element has a monotone map $f\colon A\to A$ with
$f(a)>a$ for all $a$.* Well-order the set $A$ by $\prec$. Let $W$ consist of the $a$ such that
$b<a$ for every $b\prec a$. On $W$ the two orders agree, so $W$ is well-ordered by $<$. For
each $a$, the $\prec$-least element $w$ with $w\ge a$ belongs to $W$. So every element of $A$
is at most an element of $W$, and, as $A$ has no greatest element, less than some element of
$W$. Let $f(a)$ be the least element of $W$ greater than $a$. If $a\le a'$, then $f(a')$ is an
element of $W$ greater than $a$, so $f(a)\le f(a')$.

Apply this to $C$, and to the complement of $C$ with its order reversed. The two maps together
give a map $X\to X$ that moves the points of $C$ up within $C$ and the other points down within
the complement. It is monotone and has no fixed point, a contradiction. $\blacksquare$
