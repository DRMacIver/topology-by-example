---
value: independent
cases:
  - axioms: [ch]
    value: true
    status: lean
    lean: TopologyByExample.MichaelScale.Scale.continuum
    lean_proof: 'fun h ↦ (TopologyByExample.MichaelScale.Scale.continuum TopologyByExample.MichaelScale.full (ℕ)).trans h'
  - axioms: [~ch]
    value: false
    status: lean
    lean: TopologyByExample.MichaelScale.Scale.continuum
    lean_proof: 'fun h he ↦ h ((TopologyByExample.MichaelScale.Scale.continuum TopologyByExample.MichaelScale.full (ℕ)).symm.trans he)'
---
The [cardinality](../../families/michael-scale-powers/results/size.md) is
$\mathfrak c$, so equality to $\aleph_1$ is equivalent to CH. $\blacksquare$
