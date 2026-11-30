---
value: independent
cases:
  - axioms: [tower-number-aleph-one]
    value: true
    status: lean
    lean: TopologyByExample.FranklinRajagopalanInitial.pseudocompactSpace_of_towerNumber_eq
  - axioms: [~tower-number-aleph-one]
    value: false
    status: lean
    lean: TopologyByExample.FranklinRajagopalanInitial.not_pseudocompactSpace_of_towerNumber_ne
---
The space is pseudocompact if $\mathfrak{t} = \aleph_1$, and not pseudocompact if
$\mathfrak{t} \ne \aleph_1$.

## If $\mathfrak{t} = \aleph_1$

Then $X_1$ is [countably compact](countably-compact.md), and
[countably compact spaces are pseudocompact](../../theorems/countably-compact-implies-pseudocompact.md).
$\blacksquare$

## If $\mathfrak{t} \ne \aleph_1$

Then $X_1$ is [not limit point compact](limit-point-compact.md). It is
[normal](normal.md). If it were pseudocompact, it would be limit point compact, since
[normal pseudocompact spaces are limit point compact](../../theorems/normal-pseudocompact-implies-limit-point-compact.md).
So it is not pseudocompact. $\blacksquare$
