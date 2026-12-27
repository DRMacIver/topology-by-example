---
name: 'Matching countable dense sets by an increasing bi-Lipschitz map'
kind: general
status: lean
lean: TopologyByExample.LeftDeletion.bilipschitz
concerns:
  properties: [countable-dense-homogeneous]
references:
  - source: van-mill-2013-n-homogeneity
    locator: '§6, Lemma 6.2, p. 868'
    note: 'The matching estimate is used in the construction. Here the matching map is chosen increasing.'
---
## Statement

Let $D,E$ be countable dense subsets of the real line.
There is an increasing homeomorphism $h\colon\mathbb R\to\mathbb R$
with $h[D]=E$ such that both $h$ and $h^{-1}$ are $2$-Lipschitz.

## Proof

We match finite sets with strict slope bounds, then pass to the limit.

*Extending a finite match.* Require the slope of every secant of the
finite graph to lie strictly between $1/2$ and $2$. Writing
$r(a,b)=b-5a/4$, this amounts to
$$
|r(a,b)-r(c,d)|<\tfrac34|a-c|
$$
for any two distinct matched pairs. To match a new input $x$, the
old pair $(a,b)$ allows $r(x,y)$ to range over the open interval of
centre $r(a,b)$ and radius $3|x-a|/4$. Any two such intervals meet
by the displayed inequality and the triangle inequality. A finite
family of pairwise intersecting open intervals has a common open
interval, since the largest left endpoint is below the smallest
right endpoint. With no old pairs there is no restriction. Choose
$y\in E$ satisfying all the bounds by density. The positive slopes
ensure $y$ is unused. The same extension works for a new output by
interchanging the coordinates, since reciprocation preserves the
slope bounds.

*Extending to the line.* Enumerate $D$ and $E$. Alternating the two
extensions, skipping already matched points, gives a bijection
$g\colon D\to E$. The function $x\mapsto g(x)-5x/4$ on $D$ is
$3/4$-Lipschitz and extends with the same bound by taking limits
along sequences from $D$. Adding $5x/4$ gives a continuous map $h$
with every secant slope in $[1/2,2]$. Its image is an interval
containing the dense set $E$, so it is onto. The slope bounds give
strict increase and both Lipschitz estimates. $\blacksquare$
