---
name: Countable linear covers give continuumwise-dense sets
kind: general
status: lean
lean: TopologyByExample.CountableLinearCover.exists_countable_meets_subcontinua
---
## Statement

A set $D\subseteq X$ is *continuumwise dense* if it meets every
nondegenerate compact connected subset of $X$.
Suppose that a metric space $X$ has a countable compact cover $(K_n)$
and that each $K_n$ admits an injective continuous map $c_n:K_n\to\mathbb R$.
Then $X$ has a countable continuumwise-dense subset.

## Proof

Take all points of $K_n$ whose $c_n$-coordinate is rational, and then
take the union over $n$. Injectivity gives at most one point for each
pair consisting of an index and a rational, so the resulting set $D$
is countable.

Let $C$ be a nondegenerate compact connected subset of $X$.
The closed sets $C\cap K_n$ cover the compact metric space $C$.
The Baire category theorem gives an index $n$ for which $C\cap K_n$
has nonempty interior relative to $C$. Choose a point $a$ in this
interior, another point $b\in C$, and a small positive radius $r$
such that the closed ball about $a$ in $C$ lies in $K_n$ and misses $b$.
[Boundary bumping](sierpinski-theorem.md) gives a connected subset of this closed ball containing
$a$ and a point on its boundary. Its image under $c_n$ is a nondegenerate
connected subset of the line, so it contains an interval and a rational.
The corresponding point belongs to $C\cap D$.
$\blacksquare$
