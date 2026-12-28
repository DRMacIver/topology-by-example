---
value: independent
cases:
  - axioms: [ch]
    value: true
    status: lean
    lean: TopologyByExample.RankedSupports.Mixed.sizes
    lean_proof: 'fun h ↦ ((TopologyByExample.RankedSupports.Mixed.sizes (fun _ : Unit ↦ true)).1).trans h'
  - axioms: [~ch]
    value: false
    status: lean
    lean: TopologyByExample.RankedSupports.Mixed.sizes
    lean_proof: 'fun h e ↦ h (((TopologyByExample.RankedSupports.Mixed.sizes (fun _ : Unit ↦ true)).1).symm.trans e)'
---
The [cardinality](../../families/ranked-support-products/results/sizes.md) is $\mathfrak c$.
Thus it equals $\aleph_1$ exactly when the
[continuum hypothesis](../../axioms/ch.md) holds. $\blacksquare$
