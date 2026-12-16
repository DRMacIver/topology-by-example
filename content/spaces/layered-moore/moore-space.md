---
value: true
status: lean
lean: instance
---
For each $k$ take the cover by the basic neighbourhoods $U_k(z)$.
Every point eventually belongs only to the member centred there.
Indeed the tails retreat past each fixed level. At an edge point
with distinct labels, choose $k$ beyond a bit where the labels
differ to exclude both incident vertices' neighbourhoods. This proves
the $T_1$ axiom and makes the covers a development.

Basic vertex neighbourhoods are closed. At any other vertex with a
different label, take a neighbourhood cutting off before the two
vertices can share an edge point, by choosing a length beyond the
first difference. Vertices with the same label share no incident edge
point. The ends can avoid any fixed finite set of levels.

For a closed neighbourhood of $+\infty$ inside $U_k(+\infty)$ take
that end, vertices at levels $n\ge k+1$ and edge points at levels
$n\ge k+2$. Its complement is open since it contains every edge
point incident with each of its vertices, as well as an entire
negative tail. The reversed inequalities at $-k-1$ and $-k-2$
work at $-\infty$. This proves regularity and hence Hausdorffness.
$\blacksquare$
