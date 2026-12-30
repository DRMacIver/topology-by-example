---
name: Countable fan tightness at a family of ultrafilter tips
kind: general
concerns: {properties: [countable-fan-tightness, extremally-disconnected]}
status: lean
lean: TopologyByExample.TipExtension.finite_iff
---
## Statement

In the [extension by a family of free ultrafilters](ultrafilter-tips.md),
[countable fan tightness](../properties/countable-fan-tightness.md)
holds if and only if every ultrafilter in the family is a P-point.

## Proof

At each tip use the open subspace formed by that tip and all the
nodes. The [single ultrafilter criterion](single-ultrafilter-fan-tightness.md)
gives necessity by inheritance. For sufficiency, restrict each set
accumulating at the tip to this open neighbourhood and take the
finite selections there. At an isolated point every set whose
closure contains the point already contains it. $\blacksquare$
