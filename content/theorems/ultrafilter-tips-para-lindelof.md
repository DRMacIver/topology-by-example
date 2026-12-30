---
name: An extension by ultrafilter tips is para-Lindelöf exactly when it has countably many tips
kind: general
concerns: {properties: [separable, countable-extent, para-lindelof, lindelof]}
status: lean
lean: TopologyByExample.TipExtension.para_iff
---
## Statement

An [extension by ultrafilter tips](ultrafilter-tips.md) is [para-Lindelöf](../properties/para-lindelof.md) if and only if
it has at most countably many tips.

## Proof

If there are countably many tips or fewer, the space is countable,
hence Lindelöf and [para-Lindelöf](lindelof-implies-para-lindelof.md).
Conversely, the space is [separable](ultrafilter-tips.md). If it is para-Lindelöf,
it is [meta-Lindelöf](para-lindelof-implies-meta-lindelof.md)
and therefore [Lindelöf](separable-meta-lindelof-implies-lindelof.md).
[Every set of tips is closed](ultrafilter-tips.md). Thus the tips form a closed
discrete subspace, which must be countable. $\blacksquare$
