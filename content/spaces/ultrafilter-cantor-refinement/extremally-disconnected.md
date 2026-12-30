---
value: false
status: lean
lean: TopologyByExample.UltrafilterRows.not_extremally_disconnected
---
## Proof

The seed $D$ is dense in the ordinary Cantor set, which has no
isolated points. Thus $D$ has no isolated points in its ordinary
topology either. Choose two disjoint subsets of $D$ dense in that
topology, for instance by choosing two fresh points in each member
of a countable base of nonempty open sets.

In the [refinement](index.md) both subsets are open, since every
point of $D$ is isolated. Their ordinary closures are the entire
Cantor set, so [their closures in the refinement meet](results/common-closure.md).
Disjoint open sets in an extremally disconnected space have disjoint
closures. $\blacksquare$
