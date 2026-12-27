---
name: The nine homeomorphism orbits
order: 2
status: lean
lean: TopologyByExample.FiniteSubsetOrder.LeafPairs.nine_orbits
---
## Statement

The [space with paired leaves](../index.md) has nine homeomorphism orbits.

## Proof

By the [description of homeomorphisms](fourth-power.md), the four
levels of $P$ are preserved, as are the four corresponding sets of
leaves and the set of selectors. Each translation by $a\in G$ acts
on $P$ and on the corresponding leaves. Sending $f$ to the function
$g\mapsto f(g+a)$ extends it to an order automorphism. We may also
choose any subset of $G$ and interchange the two leaves of every
$(g,a)$ with $g$ in that subset. This fixes $P$ pointwise and
complements $f(g)$ precisely on that subset. The comparisons with leaves are preserved,
and the operation is its own inverse. These order automorphisms are
homeomorphisms for the upper set topology. Translations act transitively
on each level and, with the interchanges, on each corresponding set
of leaves. Two selectors are interchanged by flipping at precisely
the places where they differ. $\blacksquare$
