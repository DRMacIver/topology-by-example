---
name: 'Single gamma selections at the tower number'
kind: general
status: lean
lean: TopologyByExample.ScaleSets.exists_real_sOne_gamma_gamma_cardinal_tower
references:
  - source: tsaban-2011-selection-survey
    locator: §3.1
---
## Statement

Some subspace of $\mathbb R$ of size
[$\mathfrak t$](../axioms/tower-number-aleph-one.md) satisfies
[$S_1(\Gamma,\Gamma)$](selection-principles.md).

## Proof

We have $\mathfrak t=\mathfrak p\leq\mathfrak b$ by
[the tower equality](pseudo-intersection-number-eq-tower-number.md)
and the [bounding inequality](pseudo-intersection-number-le-bounding-number.md).
If $\mathfrak t<\mathfrak b$ use the
[critical cardinal of $S_1(\Gamma,\Gamma)$](selection-critical-cardinals.md).

Suppose $\mathfrak t=\mathfrak b$. Build a tower of infinite sets
$A_\alpha\subseteq\mathbb N$ decreasing strictly modulo finite
sets, with unbounded increasing enumerations. At each stage
take an infinite pseudo-intersection of the earlier sets.
Split it into two infinite parts and thin one so its enumeration
exceeds the current member of a prescribed unbounded family.
Use the tower together with all finite sets, coded in the Cantor
set. The cardinality is $\mathfrak t$.

Take a sequence of open $\gamma$-covers and enumerate infinitely
many distinct members of each. For $n\leq k$ choose a member of
cover $n$ of index at least $k$ containing every subset of $[0,k)$.
There are only finitely many such subsets. By openness this member
contains every point missing $[k,l)$ for some $l>k$. Let $g(k)$
bound the resulting endpoints for all $n\leq k$.

Some $A_\alpha$ misses $[k,g(k))$ for infinitely many $k$.
Otherwise iterate $g$ starting at zero. Every tower member would
meet all sufficiently late successive intervals of this sequence.
Its $j$-th element would eventually lie below the $(2j+1)$-st
iterate, a common eventual bound.

For each earlier $A_\beta$ record the membership thresholds in
the covers, beyond which every enumerated member contains it.
There are fewer than $\mathfrak b$ such functions. Choose a common
eventual bound and, at cover $n$, use a gap starting beyond both
$n$ and the bound at $n$. The corresponding member covers each
earlier set eventually. The later sets are almost contained in
$A_\alpha$ and hence eventually miss the chosen intervals, as do
all finite sets. Thus every point is covered eventually. Properness
makes the range infinite, as required. $\blacksquare$
