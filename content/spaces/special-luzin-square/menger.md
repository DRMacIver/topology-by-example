---
value: false
status: lean
lean: TopologyByExample.ForbiddenTriples.special_luzin_square_not_menger
lean_proof: TopologyByExample.ForbiddenTriples.special_luzin_square_not_menger required_pos_ch
---
For each $n$, cover the square by the open sets
$$
U_{n,k}=\{(x,y):x(n)+y(n)<k\},\qquad k\in\mathbb Z.
$$
After any finite selections choose $b(n)$ bounding all indices $k$
selected in round $n$. Since $L$ has [full sumset](../special-luzin-set/results/full-sumset.md),
there are $x,y\in L$ with $x+y=b$. Every selected set misses $(x,y)$.
$\blacksquare$
