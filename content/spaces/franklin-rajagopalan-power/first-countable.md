---
value: independent
cases:
  - axioms: [tower-number-aleph-one]
    value: true
    status: lean
    lean: TopologyByExample.FranklinRajagopalanPower.firstCountableTopology_of_towerNumber_eq
  - axioms: [~tower-number-aleph-one]
    value: false
    status: lean
    lean: TopologyByExample.FranklinRajagopalanPower.not_firstCountableTopology_of_towerNumber_ne
---
The space is first countable if $\mathfrak{t} = \aleph_1$, and not first
countable if $\mathfrak{t} \ne \aleph_1$. By the theorem that
[a countable power is first countable exactly when the space is](../../theorems/countable-power-first-countable.md),
$X^{\mathbb{N}}$ is first countable exactly when $X$ is, and
[$X$ is first countable exactly when $\mathfrak{t} = \aleph_1$](../franklin-rajagopalan-space/first-countable.md).
$\blacksquare$
