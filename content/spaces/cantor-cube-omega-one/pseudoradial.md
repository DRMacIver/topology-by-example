---
value: independent
cases:
  - axioms: [~splitting-number-aleph-one]
    value: true
    status: lean
    lean: TopologyByExample.MartinPower.cantor_pseudo
  - axioms: [splitting-number-aleph-one]
    value: false
    status: lean
    lean: TopologyByExample.MartinPower.cantor_no_pseudo
---
The cube is compact Hausdorff and has a base of size at most
$\aleph_1$, using finitely many coordinates and countable bases
in each. Thus [pseudoradiality](../../theorems/pseudoradial-character-aleph-one.md)
is equivalent to [sequential compactness](sequentially-compact.md),
which holds exactly when $\mathfrak s>\aleph_1$. $\blacksquare$
