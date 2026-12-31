---
name: 'Adherence on images of compact sequential spaces in dimension at most one'
kind: general
concerns:
  properties: [dim-at-most-one, compact, sequential, countably-compact]
status: lean
lean: TopologyByExample.TailDimension.bounded_core_of_sequential_image
---
## Statement

Assume $X$ has [dimension at most one](../properties/dim-at-most-one.md)
and every point closure $P(x)$ is compact. Let $K=f[Y]$ for a continuous
$f:Y\to X$ with $Y$ [compact](../properties/compact.md) and
[sequential](../properties/sequential.md). Let $(D_i)$ be a decreasing
family of closed sets with empty intersection, indexed by a partially
ordered set in which every finite subset, including the empty set,
has a least upper bound. Set
$$
C=\bigcap_i\bigcap_{V\text{ open},\ D_i\subseteq V}\overline V.
$$
Some $D_i$ misses $\overline{K\cap C}$.

## Proof

Put $H=K\cap C$. This is compact since $C$ is closed.
The [countable compactness argument](dimension-one-bounded-core.md)
gives countable compactness of $\overline H$.
For each $i$ consider the following subset of the parameter space
$$
B_i=\{t\in Y:f(t)\in C,\quad P(f(t))\cap D_i\ne\varnothing\}.
$$
We show that $B_i$ is closed. Suppose $t_n\to t$ with $t_n\in B_i$.
Then $f(t)\in C$. Choose $b_n\in P(f(t_n))\cap D_i$. All $b_n$
belong to $\overline H$, so they have a cluster point $y$ there.
As $D_i$ is closed we have $P(y)\subseteq D_i$. By
[contact along a sequence](dimension-one-sequential-core-contact.md),
$P(f(t))$ meets $P(y)$. Thus $t\in B_i$. Sequentiality of $Y$ proves
the claim.

The $B_i$ decrease to the empty set by compactness of each $P(f(t))$.
Compactness of $Y$ gives $B_j=\varnothing$ for some $j$.
If $z\in D_j\cap\overline H$, then by the
[contact argument for compact sets](dimension-one-bounded-core.md)
some $f(t)\in H$ satisfies $P(f(t))\cap P(z)\ne\varnothing$.
This gives $t\in B_j$, since $P(z)\subseteq D_j$. $\blacksquare$
