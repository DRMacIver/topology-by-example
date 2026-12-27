---
name: "Natural-valued upper bounds on $\\Delta$-spaces"
kind: general
concerns: {properties: [delta-set-space]}
status: lean
lean: TopologyByExample.DeltaSetSpace.iff_majorants
---
## Statement

A space $X$ is a [$\Delta$-space](../properties/delta-set-space.md) if and only if for each
$f:X\to\mathbb N$ there is a function $g:X\to\mathbb N$
with $f\le g$ such that $\{x:g(x)\le n\}$ is closed for every $n$.

## Proof

Apply the [closed cover criterion](delta-set-space-closed-cover-criterion.md)
to the increasing sets $\{x:f(x)\le n\}$.
Given the resulting closed cover $(F_n)$, let $g(x)$ be the least
$n$ with $x\in F_n$. Then $f(x)\le g(x)$, and the sublevel
sets of $g$ are finite unions of closed sets.

Conversely, given an increasing cover $(H_n)$, let $f(x)$ be the
first index with $x\in H_n$. A function $g$ as above gives a closed
refinement by taking $F_n=\{x:g(x)\le n\}$. $\blacksquare$
