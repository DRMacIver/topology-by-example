---
name: Ultrafilter extensions are extremally disconnected
kind: general
concerns: {properties: [extremally-disconnected, dense-isolated-points]}
status: lean
lean: TopologyByExample.TipExtension.extremally_disconnected
---
## Statement

The [space obtained by attaching ultrafilter tips](ultrafilter-tips.md)
is [extremally disconnected](../properties/extremally-disconnected.md)
for every family of ultrafilters.

## Proof

Let $W$ be open and let $b_i\in\overline W$. If $b_i\in W$
then $W\cap\mathbb N$ is large for $U_i$. Otherwise it is still
large, since if it were small, the remaining nodes together with
$b_i$ would give a neighbourhood of $b_i$ disjoint from $W$.
Thus $\overline W$ is open at each of its tips. $\blacksquare$
