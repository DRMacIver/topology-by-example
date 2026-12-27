---
name: 'A product over a closed parameter disc'
status: lean
lean: TopologyByExample.exists_homeomorph_juliaGraphOver
order: 42
---
## Statement

If $c\notin\partial M$, for each $\varepsilon>0$ there is a closed disc $D$
about $c$ of positive radius missing $\partial M$ and a homeomorphism
$$
 D\times J_c\longrightarrow \{(b,z):b\in D,\ z\in J_b\},\qquad
 (b,x)\longmapsto (b,h_b(x)).
$$
Here $h_c$ is the identity, $h_b\circ f_c=f_b\circ h_b$ on $J_c$ and
$|h_b(x)-x|<\varepsilon$.

## Proof

The [matching argument](matched-orbits.md) gives a common tolerance
$\delta<\varepsilon$ on a neighbourhood of $c$. Take $D$ inside this
neighbourhood and disjoint from $\partial M$. The Julia sets vary
[continuously throughout $D$](continuity.md). Apply the
[product theorem for matched orbits](../../../theorems/orbit-matching-product.md).
Uniqueness makes the matching the identity at $c$ and intertwines
the maps in every fibre. $\blacksquare$
