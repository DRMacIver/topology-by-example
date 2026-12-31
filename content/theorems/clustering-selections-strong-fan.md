---
name: 'From cluster points of selections to strong fan tightness'
kind: general
concerns:
  properties: [countable-tightness, countable-strong-fan-tightness]
status: lean
lean: TopologyByExample.Alpha.CompactProducts.strong_fan
---
## Statement

Suppose $X$ has [countable tightness](../properties/countable-tightness.md).
Assume that for every $x$ and open neighbourhood $U$ of $x$ there
are decreasing neighbourhoods $V_n$ of $x$ such that every sequence
$a_n\in V_n$ has a cluster point in $U$. Then $X$ has
[countable strong fan tightness](../properties/countable-strong-fan-tightness.md).

## Proof

Suppose $x\in\overline{A_n}$ for every $n$. Choose countable
$B_n\subseteq A_n$ with $x\in\overline{B_n}$. As in the
[core-compact case](core-compact-countable-tightness-strong-fan.md),
assign distinct natural numbers to all finite initial segments of
choices $a=(a_n)$ with $a_n\in B_n$. There are countably many such
segments, so we can make the code of each segment at least its length.
Write $i_a(k)$ for the code of the initial segment of length $k$ and
$I_a$ for the set of these codes. For distinct choices the sets $I_a$
have finite intersection.

Let $S$ be the set of cluster points of the sequences
$(a_{i_a(k)})_k$ over all choices $a$. Given an open neighbourhood
$U$ of $x$, take $V_n$ as in the hypothesis and choose
$a_n\in B_n\cap V_n$. Since $i_a(k)\ge k$, we have
$a_{i_a(k)}\in V_k$. Thus $S$ meets $U$.

By countable tightness choose countably many points of $S$ with
$x$ in their closure. For each of them fix a witnessing choice $a$
and list the resulting choices without repetitions. For $b_n$ take
$a_n$ from the first listed choice with $n\in I_a$, or any point
of $B_n$ if there is none. For each listed choice, earlier choices
use only finitely many of its codes. Hence the range of $(b_n)$
contains all sufficiently late terms of each witnessing sequence.
Its closure therefore contains the chosen cluster points and hence $x$.
$\blacksquare$
