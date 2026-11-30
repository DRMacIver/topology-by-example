---
value: independent
cases:
  - axioms: [tower-number-aleph-one]
    value: true
    status: lean
    lean: TopologyByExample.FranklinRajagopalanInitial.seqCompactSpace_of_towerNumber_eq
  - axioms: [~tower-number-aleph-one]
    value: false
    status: lean
    lean: TopologyByExample.FranklinRajagopalanInitial.not_seqCompactSpace_of_towerNumber_ne
---
The space is sequentially compact if $\mathfrak{t} = \aleph_1$, and not sequentially
compact if $\mathfrak{t} \ne \aleph_1$.

## If $\mathfrak{t} = \aleph_1$

Then $X_1 = X$, since [the initial part is the whole space exactly when $\mathfrak{t} = \aleph_1$](results/equals-whole-space-iff.md),
and the Franklin–Rajagopalan space is
[sequentially compact](../franklin-rajagopalan-space/sequentially-compact.md).
$\blacksquare$

## If $\mathfrak{t} \ne \aleph_1$

Then $X_1$ is [not countably compact](countably-compact.md), and
[sequentially compact spaces are countably compact](../../theorems/sequentially-compact-implies-countably-compact.md).
$\blacksquare$
