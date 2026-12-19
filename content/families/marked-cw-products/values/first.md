---
property: trivial-first-homology
value: true
when: [no-plane]
status: lean
lean: TopologyByExample.CWProducts.first
lean_proof: "(TopologyByExample.CWProducts.first m).mpr h_no_plane"
---
The first factor is acyclic and all other factors are simply connected.
The first homology of a path connected product is the direct sum of the
first homology groups of its factors, by abelianisation. The [retraction](../index.md)
is a homotopy equivalence. $\blacksquare$
