---
name: An extension by free ultrafilter tips has countable fan tightness exactly when each ultrafilter is a P-point
kind: general
concerns: {properties: [countable-fan-tightness]}
status: lean
lean: TopologyByExample.TipExtension.finite_iff
---
## Statement

Let $X$ be the [extension by the ultrafilter tips](ultrafilter-tips.md)
$(U_i)_{i\in I}$, where every $U_i$ is a free ultrafilter on $\mathbb N$.
Then $X$ has [countable fan tightness](../properties/countable-fan-tightness.md)
if and only if every $U_i$ is a
[P-point](../glossary/p-point.md).

## Proof

At each tip use the open subspace formed by that tip and all the
nodes. The [single ultrafilter criterion](single-ultrafilter-fan-tightness.md)
gives necessity, since countable fan tightness
[passes to subspaces](fan-tightness-hereditary.md). For sufficiency, restrict each set
accumulating at the tip to this open neighbourhood and take the
finite selections there. At an isolated point every set whose
closure contains the point already contains it. $\blacksquare$
