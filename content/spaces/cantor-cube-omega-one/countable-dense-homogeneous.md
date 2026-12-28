---
value: independent
cases:
  - axioms: [martins-axiom-aleph-one]
    value: true
    status: lean
    lean: TopologyByExample.MartinPower.cube_ma
  - axioms: [ch]
    value: false
    status: lean
    lean: TopologyByExample.MartinPower.cube_ch
references:
  - source: hart-van-mill-simon-2014-recent-progress-iii
    locator: 'Arhangel’skii and van Mill, Topological Homogeneity, §15, immediately after Corollary 15.4'
    note: 'The authors credit Steprāns and Zhou for the positive case.'
---
Under [Martin’s axiom at $\aleph_1$](../../axioms/martins-axiom-aleph-one.md)
apply the [matching theorem](../../theorems/martin-powers-matching.md)
with $\kappa=\aleph_1$. Every $\sigma$-centred order satisfies the
countable chain condition, and the discrete factor has the
[required tests and moves](../../theorems/martin-powers-cantor-cube.md).

Under [CH](../../axioms/ch.md) there are exactly continuum many
coordinates. The [obstruction at that exponent](../../theorems/continuum-power-not-cdh.md)
applies. $\blacksquare$
