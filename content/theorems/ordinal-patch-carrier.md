---
name: 'Isolating the complement of a closed ordinal subspace'
kind: general
status: lean
lean: TopologyByExample.OrdinalPatches.carrier_example
---
## Statement

Every closed subset $A$ of the [first uncountable ordinal](../spaces/omega-one/index.md)
is the carrier of a system of [compact ordinal patches](../families/ordinal-patches/index.md).

## Proof

Use $K_\alpha=A\cap[0,\alpha]$ on $A$ and singletons elsewhere.
All patches are compact by closedness of $A$ and compactness
of ordinal intervals. At $x\in K_\alpha$ in the first case,
$K_x$ agrees with $K_\alpha$ on the [open initial segment](../spaces/omega-one/results/closed-initial-segments-open.md)
$[0,x]$. The singleton case is immediate. $\blacksquare$
