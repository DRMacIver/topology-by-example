---
name: 'Exactly ten joint profiles under the Cohen trace hypothesis'
kind: general
concerns:
  properties: [alpha-1, alpha-1-5, alpha-2, alpha-3, alpha-4, full-transversal-dichotomy, partial-transversal-dichotomy]
axioms: [cohen-row-traces]
status: lean
lean: TopologyByExample.Alpha.Transversal.Profile.ten_cohen
---
## Statement

Assume the [Cohen trace hypothesis](../axioms/cohen-row-traces.md).
Exactly ten [joint profiles](transversal-spectrum.md) occur.
They are all rows of the [table of eleven](transversal-eleven-profiles.md)
except row 2, the one with $\alpha_{1.5}$ but without $\alpha_1$.

## Proof

[Every $\alpha_{1.5}$ space has $\alpha_1$](cohen-alpha-1-5-implies-alpha-1.md).
But [some countable $\alpha_2$ space fails $\alpha_{1.5}$](cohen-alpha-2-without-1-5.md)
and thus [fails $\alpha_1$](alpha-1-implies-alpha-1-5.md). The [criterion for ten](transversal-spectrum-ten.md)
applies. These two facts exclude row 2 and give row 3 respectively,
in addition to the [nine ZFC profiles](transversal-nine-profiles.md). $\blacksquare$
