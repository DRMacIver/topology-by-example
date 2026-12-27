---
name: 'Expanding a closed discrete set'
order: 12
status: lean
lean: TopologyByExample.MooreGraphs.Data.expands_iff
references:
  - source: laberge-landver-1994-reflection
    locator: 'arXiv version 1, Theorem 2, pp. 3–4'
---
## Statement

A *disjoint expansion* of a subset $D$ of a space assigns to each point
of $D$ an open neighbourhood, with all these neighbourhoods pairwise
disjoint. A closed discrete subset $D$ of $X(A)$ has a disjoint expansion
if and only if some cutoff separates $\{x:v_x\in D\}$.

## Proof

*Sufficiency.* Use the stars at the chosen thresholds. Two
distinct stars could meet only at an edge with both levels at
least the chosen thresholds, excluded by the cutoff test.
The edges in $D$ form a closed set since every subset of $D$
is closed. Remove these edges from the stars and assign each
of them its singleton.

*Necessity.* Shrink each open neighbourhood at a vertex to
a star. An edge reaching both thresholds would lie in both
neighbourhoods. Extend the cutoffs by zero at the other labels. $\blacksquare$
