---
name: 'A space has property α₂ exactly when every tree of convergent sequences has a convergent branch'
kind: general
concerns:
  properties: [alpha-2]
status: lean
lean: TopologyByExample.BranchHedgehog.alpha_two_iff
---
## Statement

A space $X$ has [property $\alpha_2$](../properties/alpha-2.md)
if and only if every tree of countably infinite rows converging
to a common point has a branch converging to that point, in the
following sense.

Take $x\in X$ and for every finite word $w$ of natural numbers
choose a sequence $f_w\colon\mathbb N\to X$ whose range is
infinite and converges to $x$ as a set, meaning that every
neighbourhood of $x$ contains all but finitely many of its points. There must be
$h\colon\mathbb N\to\mathbb N$, with $h\restriction n$ the word of its first
$n$ terms, such that
$$
f_{h\restriction n}(h(n))\longrightarrow x.
$$
Thus the digit used to choose a term also determines the next row.

## Proof

Suppose $\alpha_2$ holds. Since there are countably many words,
there is a countably infinite set $A$ converging to $x$ and
meeting each row in infinitely many points. Number its points
injectively by natural numbers. For each $w$ choose $k(w)$ so
that $f_w(k(w))$ lies in $A$ and has number at least $|w|$.
Define $h(n)=k(h\restriction n)$ recursively. Each neighbourhood
of $x$ misses only finitely many members of $A$, and hence misses
no selected term beyond the largest number of any exception.

Conversely, let $S_i$ be countably infinite sets converging to $x$
and choose distinct $c_i(j)\in S_i$ for $j\in\mathbb N$. List
all pairs $(i,k)$ of natural numbers. When the $n$th pair is
$(i,k)$, assign the row $j\mapsto c_i(k+j)$ to every word of
length $n$. A convergent branch selects points in $S_i$ with
arbitrarily large indices, for every $i$. Its range is the
required countably infinite set. $\blacksquare$
