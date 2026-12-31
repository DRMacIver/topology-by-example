---
name: An extension by free ultrafilter tips has countable strong fan tightness exactly when each ultrafilter is a rapid P-point
kind: general
concerns: {properties: [countable-strong-fan-tightness]}
status: lean
lean: TopologyByExample.TipExtension.singleton_iff
---
## Statement

Let $X$ be the [extension by the ultrafilter tips](ultrafilter-tips.md)
$(U_i)_{i\in I}$, where every $U_i$ is a free ultrafilter on $\mathbb N$.
Then $X$ has [countable strong fan tightness](../properties/countable-strong-fan-tightness.md)
if and only if every $U_i$ is a
[rapid P-point](single-ultrafilter-strong-fan-tightness.md).

## Proof

As for [finite selections](ultrafilter-tips-fan.md), the selection rule
need only be tested at each tip, in the open subspace formed by that
tip and all the nodes. Use the
[singleton selection criterion](single-ultrafilter-strong-fan-tightness.md)
there. $\blacksquare$
