---
value: independent
cases:
  - axioms: [tower-number-aleph-one]
    value: true
    status: lean
    lean: TopologyByExample.FranklinRajagopalanInitial.limitPointCompact_of_towerNumber_eq
  - axioms: [~tower-number-aleph-one]
    value: false
    status: lean
    lean: TopologyByExample.FranklinRajagopalanInitial.not_limitPointCompact_of_towerNumber_ne
---
The space is limit point compact if $\mathfrak{t} = \aleph_1$, and not limit point
compact if $\mathfrak{t} \ne \aleph_1$.

## If $\mathfrak{t} = \aleph_1$

Then $X_1$ is [countably compact](countably-compact.md), and
[countably compact spaces are limit point compact](../../theorems/countably-compact-implies-limit-point-compact.md).
$\blacksquare$

## If $\mathfrak{t} \ne \aleph_1$

Then $X_1$ is [not countably compact](countably-compact.md). It is
[Hausdorff](t2.md), hence T₁, since
[Hausdorff spaces are T₁](../../theorems/t2-implies-t1.md). If it were limit point
compact, it would be countably compact, since
[limit point compact T₁ spaces are countably compact](../../theorems/t1-limit-point-compact-implies-countably-compact.md).
So it is not limit point compact. $\blacksquare$
