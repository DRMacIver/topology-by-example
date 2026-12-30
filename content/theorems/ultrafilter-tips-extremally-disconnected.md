---
name: Every extension by ultrafilter tips is extremally disconnected
kind: general
concerns: {properties: [extremally-disconnected]}
status: lean
lean: TopologyByExample.TipExtension.extremally_disconnected
---
## Statement

The [extension by the ultrafilter tips](ultrafilter-tips.md)
$(U_i)_{i\in I}$ is
[extremally disconnected](../properties/extremally-disconnected.md)
for every family $(U_i)_{i\in I}$ of ultrafilters on $\mathbb N$.

## Proof

Let $W$ be open and let $b_i\in\overline W$. If $b_i\in W$
then $W\cap\mathbb N\in U_i$. This also holds if $b_i\notin W$:
otherwise $\mathbb N\setminus W\in U_i$, and these nodes together with
$b_i$ form a neighbourhood of $b_i$ disjoint from $W$. Hence
$\overline W\cap\mathbb N\in U_i$ for every tip $b_i\in\overline W$, and
$\overline W$ is open. $\blacksquare$
