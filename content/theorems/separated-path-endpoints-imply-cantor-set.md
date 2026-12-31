---
name: A Cantor set from a real function separating path endpoints
kind: general
concerns: {properties: [path-connected, contains-cantor-set]}
status: lean
lean: TopologyByExample.ContainsCantorSet.of_joined
---
## Statement

Suppose $x$ and $y$ are joined by a path in a space $X$. If some
continuous $f\colon X\to\mathbb R$ satisfies $f(x)\ne f(y)$, then
$X$ [contains a Cantor set](../properties/contains-cantor-set.md).
No separation axiom on $X$ is required.

## Proof

Let $p\colon[0,1]\to X$ join $x$ to $y$ and put $g=f\circ p$.
Each value of $g$ is attained at a first time, since its fibre is
compact. Let $T$ be the set of these first times. Then $g$ is
injective on $T$ and $T$ is uncountable, since the range of $g$
contains the interval between $f(x)$ and $f(y)$.

Fix a countable dense subset $D$ of $[0,1]$. We have
$$
T=\bigcap_{d\in D}\left([0,d]\cup
  \{t\in[0,1]:g(t)\notin g([0,d])\}\right).
$$
Indeed, if $g(s)=g(t)$ with $s<t$, any $d\in D$ strictly between
$s$ and $t$ excludes $t$ from the intersection. Conversely, exclusion
at $d$ gives an earlier occurrence at some $s\le d<t$.

Each $g([0,d])$ is compact, so each term of the intersection is the
union of a closed set and an open set in $[0,1]$. Such a union is a
$G_\delta$. Hence $T$ is a $G_\delta$ in $[0,1]$ and is therefore
[Polish](../properties/polish.md). The
[perfect set theorem](uncountable-polish-contains-cantor-set.md)
gives a Cantor set $C\subseteq T$.

By compactness, $g|_C$ is a homeomorphism onto $g(C)$. Thus $p|_C$
is an embedding, with continuous inverse $(g|_C)^{-1}\circ f|_{p(C)}$.
$\blacksquare$
