---
value: independent
cases:
  - axioms: [ch]
    value: true
    status: lean
    lean: TopologyByExample.Pruefer.continuum_of_ch
    lean_proof: "TopologyByExample.Pruefer.continuum_of_ch TopologyByExample.Pruefer.cardinality_example"
  - axioms: [bounding-number-aleph-one, ~ch]
    value: false
    status: lean
    lean: TopologyByExample.Pruefer.not_continuum_of_small
    lean_proof: "TopologyByExample.Pruefer.not_continuum_of_small TopologyByExample.Pruefer.cardinality_example"
---
A [closed discrete subset of size continuum exists exactly when](../../families/prufer-surfaces/results/discrete-continuum.md)
$|A|=\mathfrak c$. The [set of centres](../../theorems/prufer-scale-centres.md)
has size $\mathfrak b$. Under the [continuum hypothesis](../../axioms/ch.md)
we have $\mathfrak b=\mathfrak c$, since
[$\aleph_1\le\mathfrak b\le\mathfrak c$](../../theorems/bounding-number-bounds.md),
while
[$\mathfrak b=\aleph_1$](../../axioms/bounding-number-aleph-one.md)
and the failure of the continuum hypothesis give $\mathfrak b<\mathfrak c$.
$\blacksquare$
