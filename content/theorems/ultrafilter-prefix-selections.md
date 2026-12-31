---
name: Ultrafilters with singleton selections on a normal Cantor tree give complete normality and countable strong fan tightness
kind: general
concerns: {properties: [countable-strong-fan-tightness, completely-normal, extremally-disconnected]}
status: lean
lean: TopologyByExample.TipExtension.branching
---
## Statement

Let $Q\subseteq 2^\omega$ be such that the ordinary
[Cantor-tree space](cantor-tree-tip-codes.md) on $Q$ is
[normal](../properties/normal.md). Let $F$ be a free ultrafilter on
$\mathbb N$ with the singleton selection property: for every sequence
$(A_n)$ of members of $F$ there are $x_n\in A_n$ with
$\{x_n:n\in\mathbb N\}\in F$.

Then the [extension by the images of $F$ on binary prefixes](ultrafilter-prefix-codes.md)
is [completely normal](../properties/completely-normal.md) and
[extremally disconnected](../properties/extremally-disconnected.md),
and has [countable strong fan tightness](../properties/countable-strong-fan-tightness.md).

## Proof

The [codes](ultrafilter-prefix-codes.md) give
[clopen separation](ultrafilter-tips-clopen.md), and
[extremal disconnectedness](ultrafilter-tips-extremally-disconnected.md)
holds for any ultrafilters. Singleton selection passes to each
image ultrafilter $U_q$ by pulling the given sets back to lengths,
making the selections there and mapping them forward again.
A free ultrafilter with singleton selections is a
[rapid P-point](single-ultrafilter-strong-fan-tightness.md), so the
[criterion for strong fan tightness](ultrafilter-tips-strong-fan.md)
applies. $\blacksquare$
