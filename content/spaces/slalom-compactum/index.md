---
name: The slalom compactum
aliases: []
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.SlalomChain.Space
  module: TopologyByExample.Spaces.SlalomCompactum
forms:
  subject: the slalom compactum
references:
  - source: borodulin-nadzieja-inamdar-2017-measures-slaloms
    locator: "§3, especially Theorems 3.5 and 3.6"
    note: "The construction here uses linear widths and membership and inclusion tests."
---
## Definition

A *slalom* $B$ assigns to each natural number $n$ a finite set
$B(n)\subseteq\mathbb N$ of size at most $n$. It is *small* if
$|B(n)|/n\to 0$ as $n\to\infty$. Write $A\subseteq^* B$ when
$A(n)\subseteq B(n)$ for all sufficiently large $n$, and $A\subseteq B$
when this holds for all $n$.

Fix a family $(A_\alpha)_{\alpha<\kappa}$ of small slaloms increasing
under $\subseteq^*$, with no slalom bounding the whole family under
$\subseteq^*$. For each small $B$ record a binary vector with coordinates
$$
p_B(n,i)=[i\in B(n)],\qquad p_B(\alpha)=[A_\alpha\subseteq B].
$$
The two kinds of coordinates are disjoint. The space $K$ is the closure
of all $p_B$ in the product of these discrete two-point spaces.

### Choosing the family

Let $\kappa$ be the least size of a family of functions $\mathbb N\to\mathbb N$
that no one slalom catches eventually, where $B$ catches $f$ eventually if
$f(n)\in B(n)$ for all sufficiently large $n$. The family of all functions
works, since one can always choose $f(n)$ outside $B(n)$. Any countable
family is caught by recording the values of its first $n$ members at $n$.

A family of fewer than $\kappa$ functions has a common eventual upper
bound, obtained by taking maxima in a catching slalom after adjoining zero.
It can also be caught with any width bound $h(n)$ tending to infinity.
Indeed, encode each function on the finite set $h^{-1}(k)$ by a natural
number and catch these codes with an ordinary slalom. At $n$ decode the
at most $h(n)$ possibilities for the restriction to $h^{-1}(h(n))$ and
read off their values at $n$.

Now take fewer than $\kappa$ small slaloms $A$. For each choose thresholds
$T_A(k)$ beyond which $k^2|A(n)|\le n$. Let $T$ eventually dominate all
$T_A$, and take $h(n)$ to be the greatest $k\le n$ with $T(k)\le n$,
or zero if no such $k$ exists. Then $h(n)\to\infty$ and for each $A$
eventually $h(n)^2|A(n)|\le n$. Encode the finite sets $A(n)$ by natural
numbers and catch these codes with width bound $h(n)$. At $n$ unite the
decoded sets satisfying the last inequality. For $h(n)>0$ the union has
size at most $n/h(n)$. Use the empty set when $h(n)=0$. This gives a
small slalom eventually containing every $A$ in the family.

Choose an uncatchable family $(f_\alpha)_{\alpha<\kappa}$ of size $\kappa$.
Recursively choose $A_\alpha$ by the preceding paragraph to bound all
earlier slaloms and the singleton slalom of $f_\alpha$ (empty at zero).
A bound for the resulting chain would catch every $f_\alpha$ eventually.
In particular the chain has no countable cofinal subfamily, since such
a subfamily would have a small upper bound.

## Description

The [countable chain condition](countable-chain-condition.md) comes from
merging two small slaloms that agree on a sufficiently long initial segment.
In contrast, any countable collection of points misses a whole open
inclusion test, so $K$ is [nonseparable](separable.md). The membership
coordinates almost determine a point. Only a single cut in a well-ordered
set remains to be specified, which gives both a
[cardinality bound](cardinality-at-most-c.md) and
[sequential compactness](sequentially-compact.md).
