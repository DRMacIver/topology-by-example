---
name: 'Two choices from each gamma cover at the bounding number'
kind: general
status: lean
lean: TopologyByExample.ScaleSets.exists_real_uTwo_gamma_gamma_cardinal_bounding
references:
  - source: tsaban-2011-selection-survey
    locator: §3.1, Update 2
  - source: tsaban-2017-selection
    locator: Theorem 4.4
---
## Statement

There is a subspace of $\mathbb R$ of size
[$\mathfrak b$](bounding-dominating-splitting-numbers.md) with
[Hurewicz](selection-principles.md) finite powers and the following
property. From each term of any sequence of open $\gamma$-covers
without finite subcovers we can choose at most two members so
that the resulting unions form a $\gamma$-cover.

The space contains no nonempty perfect subset and is not
$\sigma$-compact.

## Proof

Choose a [bounding scale](bounding-scales.md) with one additional
property. At stage $\beta$ take a common eventual bound $h$ of
earlier enumerations. Choose $f_\beta$ strictly increasing above
$h$ and the current unbounded target, requiring also
$f_\beta(j+1)>h(f_\beta(j))$. Then for $\alpha<\beta$ each
sufficiently late interval
$[f_\beta(j),f_\beta(j+1))$ contains
$f_\alpha(f_\beta(j))$. Consequently every sufficiently late
interval missing the range of $f_\alpha$ contains at most one
point of the range of $f_\beta$.

Take the ranges together with all finite subsets of $\mathbb N$,
viewed in the Cantor set. As in the
[tower selection argument](tower-gamma-example.md), for cover
$n$ and $k\geq n$ find an interval $[k,l)$ and a member with
index at least $k$ containing every point missing this interval.
Repeat starting at $l$ to obtain a second member and $[l,m)$.
For each $k$ bound all these $m$ for $n\leq k$ by $g(k)$.

Some range of $f_\alpha$ has infinitely many gaps $[k,g(k))$.
Choose starting positions above $n$ and a common eventual bound
on the earlier membership thresholds, as in the tower argument.
Finite sets and earlier ranges are eventually covered. Each
later range eventually has at most one point in the full interval,
so it misses at least one of the adjacent parts. The union of
the two choices therefore contains each point eventually. No
such union is the whole space, so these unions form a $\gamma$-cover.

The [scale theorem](bounding-scale-hurewicz-powers.md) gives the
finite powers. By [concentration](bounding-scale-concentration.md)
all [compact subsets are countable](compact-subsets-concentrated.md).
Thus a nonempty perfect subset, which would contain a Cantor set,
is impossible. The space is uncountable and cannot be $\sigma$-compact. $\blacksquare$
