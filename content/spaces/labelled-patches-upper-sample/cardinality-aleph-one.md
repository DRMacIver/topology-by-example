---
value: independent
cases:
  - axioms: [ch]
    value: true
    status: lean
    lean: TopologyByExample.FibrePatches.Carrier.size
    lean_proof: 'fun h ↦ (TopologyByExample.FibrePatches.Carrier.size (TopologyByExample.FibrePatches.sampled TopologyByExample.RoyLattice.Upper)).trans h'
  - axioms: [~ch]
    value: false
    status: lean
    lean: TopologyByExample.FibrePatches.Carrier.size
    lean_proof: 'fun h e ↦ h ((TopologyByExample.FibrePatches.Carrier.size (TopologyByExample.FibrePatches.sampled TopologyByExample.RoyLattice.Upper)).symm.trans e)'
---
The [carrier has cardinality $\mathfrak c$](../../families/labelled-cantor-patches/values/cardinality-c.md).
Its cardinality is therefore $\aleph_1$ exactly under the
[continuum hypothesis](../../axioms/ch.md). $\blacksquare$
