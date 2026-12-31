---
name: The trace of the identity on the second surface
order: 10
status: lean
lean: TopologyByExample.TriangleGroups.Marked.second_trace
---
## Statement

For $J=\ker\lambda'$ let $s_J(1)$ be the alternating trace
of the identity on chains of $J$-orbits of the second
triangle complex. Then
$$
273\,s_J(1)=-122|A_{17}|.
$$

## Proof

The $D'$-orbits of vertices are the three types, with stabiliser
orders $3,7,13$. There is one orbit per edge type, with trivial
stabiliser. The chambers form two free orbits, one of each
parity. The label map is injective on every stabiliser, so the
[same count as in the first factor](first-trace.md) gives
$$
s_J(1)=|A_{17}|\left(\frac13+\frac17+\frac1{13}-3+2\right).
$$
Multiplying by $273$ gives the formula. $\blacksquare$
