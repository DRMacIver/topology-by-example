---
name: Simultaneous selection and complete normality on a Cantor tree
kind: general
concerns: {properties: [countable-strong-fan-tightness, completely-normal, extremally-disconnected]}
status: lean
lean: TopologyByExample.TipExtension.branching
---
## Statement

In the [extension by ultrafilters on binary prefixes](ultrafilter-prefix-codes.md),
suppose the ordinary Cantor-tree space is normal and $F$
has the singleton selection property. For every sequence
$A_n\in F$ this means we can choose $x_n\in A_n$ with
$\{x_n:n\in\mathbb N\}\in F$.

The extension is [completely normal](../properties/completely-normal.md),
[extremally disconnected](../properties/extremally-disconnected.md)
and has [countable strong fan tightness](../properties/countable-strong-fan-tightness.md).

## Proof

The [codes](ultrafilter-prefix-codes.md) give
[clopen separation](ultrafilter-tips-clopen.md), and
[extremal disconnectedness](ultrafilter-tips-extremally-disconnected.md)
holds for any ultrafilters. Singleton selection passes to each
image ultrafilter $U_q$ by pulling the given sets back to lengths,
making the selections there and mapping them forward again.
Thus the [strong fan test](ultrafilter-tips-strong-fan.md)
holds at every tip. $\blacksquare$
