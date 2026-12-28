---
name: 'A partial transversal below its level'
kind: general
status: lean
lean: TopologyByExample.TransversalFans.low_transversal
---
## Statement

Let $K$ be a nonempty alphabet. For every function
$f:K^{\mathbb N}\to\mathbb N$ there is a level $n$ and a
[partial transversal](../families/transversal-fans/index.md)
at that level, with one branch for each of the $|K|$ possible
successor symbols, on which $f\le n$.

## Proof

Suppose no such partial transversal exists. For every
prefix of length $n$ there is then a symbol such that every
branch continuing with that symbol has $f(x)>n$. Otherwise
we could choose one suitable branch for each symbol.

Build a branch $y$ recursively, choosing such a symbol after
each prefix already constructed. This gives $f(y)>n$ for every
$n$, in particular for $n=f(y)$. $\blacksquare$
