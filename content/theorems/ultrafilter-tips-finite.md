---
name: Countably compact subspaces of an extension by ultrafilter tips are finite
kind: general
concerns: {properties: [countably-compact, anticompact, strongly-kc]}
status: lean
lean: TopologyByExample.TipExtension.finite
---
## Statement

In an [extension by ultrafilter tips](ultrafilter-tips.md),
every [countably compact](../properties/countably-compact.md)
subspace is finite.

## Proof

Let $S$ be countably compact. Its tips form a closed discrete
subspace, hence are finite. Suppose $S$ contains infinitely many
nodes. Split them into two infinite sets. At most one can belong
to the ultrafilter at the first tip of $S$. Retain an infinite
part outside that ultrafilter, then repeat for each remaining tip.
The final infinite set cannot accumulate at a node or at any tip of
$S$, contradicting countable compactness. $\blacksquare$

If the ultrafilters are free, each tip has a neighbourhood missing
any given node. Thus the space is $T_1$ and finite sets are closed, so
it is [strongly KC](../properties/strongly-kc.md).
