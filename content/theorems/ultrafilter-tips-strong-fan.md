---
name: Strong fan tightness at a family of ultrafilter tips
kind: general
concerns: {properties: [countable-strong-fan-tightness, extremally-disconnected]}
status: lean
lean: TopologyByExample.TipExtension.singleton_iff
---
## Statement

In the [extension by a family of free ultrafilters](ultrafilter-tips.md),
[countable strong fan tightness](../properties/countable-strong-fan-tightness.md)
holds if and only if every ultrafilter in the family is a rapid P-point.

## Proof

As for [finite selections](ultrafilter-tips-fan.md), we can
test the selection rule at each tip in its open single
ultrafilter neighbourhood. Use the
[singleton selection criterion](single-ultrafilter-strong-fan-tightness.md)
there. $\blacksquare$
