---
property: trivial-first-homology
value: true
when: [trivial]
status: lean
lean: TopologyByExample.ManifoldProducts.first
lean_proof: "(TopologyByExample.ManifoldProducts.first m odd).mpr h_trivial"
---
For a path connected space, first integral homology is the
abelianisation of its fundamental group. Thus by the
[projection to the original complex](connected.md) the groups
$H_1(M(P))$ and $H_1(|P|)$ agree. The complexes $|I|$, $|W|$
and $|H|$ are [acyclic](connected.md), so their first homology
vanishes. Both $T$ and $S^d$ are [simply connected](abelian.md).
The fundamental group of a product is the direct product of
the fundamental groups of its factors, and abelianisation of this
finite product gives the direct sum of the first homology groups.
Thus $H_1(S^d\times Y)=0$. $\blacksquare$
