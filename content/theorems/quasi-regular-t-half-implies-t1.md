---
name: Quasi-regular $T_{1/2}$ spaces are T₁
kind: implication
hypotheses: [quasi-regular, t-half]
conclusion: t1
status: lean
lean: TopologyByExample.QuasiRegularSpace.t1_of_tHalf
---
## Statement

Every [quasi-regular](../properties/quasi-regular.md)
[$T_{1/2}$](../properties/t-half.md) space is [T₁](../properties/t1.md).

## Proof

Any singleton which fails to be closed must be open. But in a quasi-regular
space every [open singleton is closed](quasi-regular-clopen-singletons.md).
$\blacksquare$
