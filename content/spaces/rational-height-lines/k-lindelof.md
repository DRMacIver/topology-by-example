---
value: false
status: lean
lean: TopologyByExample.HeightLines.not_kLindelof
---
## Proof

Use the complements of the upper sides $U(0,i)$ for $i\in I$.
Each is open. A point off the upper side can delete $B(0,i)$, sparing
itself if it belongs to the lower side. No complement is the whole
space. Since the upper sides are pairwise disjoint and
[compact sets are countable](results/countable-compacta.md), each
compact set lies in one of these complements.

Take any countable subfamily. Enlarge its labels to the range of an
injection $f\colon\mathbb N\to I$. By [construction](index.md) there
is a branch containing the transversal $T(0,f)$. This branch is compact,
since any open set containing an upper point of the branch
[covers all but finitely many of its points](core-compact.md). Yet
the branch meets every $U(0,f(n))$. Thus no member of the chosen
subfamily contains it. $\blacksquare$
