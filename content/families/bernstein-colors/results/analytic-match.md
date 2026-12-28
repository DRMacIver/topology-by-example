---
name: 'Matching two dense sets in a growing subgroup'
order: 35
status: lean
lean: TopologyByExample.BernsteinGroup.Task.matching
---
## Statement

Let $H$ be a countable additive subgroup of $\mathbb R$ mapped into
itself by a countable family $G$ of real analytic functions on the line.
Let $Y$ be countable and disjoint from $H$, and let $D,E\subseteq H$
be dense in $\mathbb R$. There is a countable additive subgroup
$K\supseteq H$ still disjoint from $Y$ and mapped into itself by
each member of $G$, and a homeomorphism $h$ of $\mathbb R$ such that
$h[K]=K$ and $h[D]=E$. Both $h$ and its inverse are real analytic.

## Proof

We build a sequence of enlargements of $H$ and finite partial matches
inside them. The partial matches will cover the union in both directions.

*The finite steps.* Start with $H_0=H$ and $h_0$ the identity. At stage
$n$ the finite match agrees with $h_n$ on a finite set $S$ of inputs
in $H_n$, with outputs in $H_n$. A matched input belongs to $D$ exactly
when its output belongs to $E$. We can request any point of $H_n$ as
an input or output. If the request is already met, leave everything
unchanged.

For a new input $x$, [a small adjustment](interpolation.md) permits
any output near $h_n(x)$ while retaining the old matches. Use bound
$2^{-n-2}$ and avoid all previous outputs by shrinking the neighbourhood.
If $x\in D$ take an output in $E$ by density. Otherwise take an output
outside $H_n$ and [adjoin it](adjoining.md), which is possible since
every open interval is uncountable. For a new output $y$, use the same
adjustment near $(h_n^{-1}(y),y)$, where the first coordinate is outside
$S$. If $y\in E$ take the input in $D$. Otherwise adjoin a fresh input
outside $H_n$. In all cases the new subgroup is still countable, misses
$Y$ and is preserved forwards by $G$.

Adding the adjustment gives $h_{n+1}$. It is a homeomorphism, since
its difference from the identity has Lipschitz constant at most
$\sum_{j\le n}2^{-j-2}<1/2$ and the contraction argument of the
[limit theorem](analytic-limit.md) applies.

*Scheduling the growing subgroups.* At each stage $i$ fix a list
$(a_{ij})_{j\ge0}$ of $H_i$, with repetitions allowed. Order the pairs
$(i,j)$ by increasing $i+j$, breaking ties by $i$, starting at index
zero. For the pair of index $k$ request $a_{ij}$ as input at step
$2k$ and as output at step $2k+1$. Since $k\ge i$, that list is
already available. Thus every member of $K=\bigcup_i H_i$ occurs
eventually on both sides of the match.

*The limit.* The union $K$ meets the subgroup, invariance and
avoidance requirements. The [analytic limit](analytic-limit.md) of
the $h_n$ realizes all matches. The schedule gives $h[K]=K$, and
the membership condition on each matched pair gives $h[D]=E$. $\blacksquare$
