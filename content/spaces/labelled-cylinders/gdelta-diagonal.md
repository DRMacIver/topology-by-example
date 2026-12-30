---
value: false
status: lean
lean: TopologyByExample.LabelledCylinders.not_gdeltaDiagonal
---
Let $V_n$ be open sets in $X\times X$ containing the diagonal.
Apply the [rectangle result](results/rectangles.md) to each $V_n$
at every length $m$. Choose distinct letters $a,b$ outside the union
of all the countable exceptional sets.

Each $V_n$ has dense open trace on $D_a\times D_b$, since any nonempty
open set there contains a rectangle with the two cylinders of the same
positive length. Both factors are [completely metrizable](results/layers.md),
so the product is completely metrizable using the maximum of the two
distances. By the Baire category theorem there is a pair of words in
$D_a\times D_b$ belonging to every $V_n$. Their first letters differ,
so the intersection cannot be the diagonal. $\blacksquare$
