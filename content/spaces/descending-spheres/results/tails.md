---
name: Homotopy type of the basic neighbourhoods
order: 2
status: lean
lean: TopologyByExample.DescendingSpheres.tail_equiv
---
## Statement

For every $n\in\mathbb N$, the neighbourhood $N_n$ is homotopy
equivalent to [McCord's six-point two-sphere](../../mccord-six-point-two-sphere/index.md).

## Proof

Take the maps $j,q$ of the [six-point retraction](retracts.md) for
$U=N_n$. We have $q j=\mathrm{id}$, so it remains to show that
$j q$ is homotopic to the identity on $N_n$.

Use the maps $s,c$ from the [local contractions](../lc.md). Then
$$
\mathrm{id}_{N_n}\ge s\le c\ge j q.
$$
For the last inequality, $c$ agrees with $j q$ on the six points.
It fixes each earlier circle, which lies above $p$. Each later circle
lies above $t_n$, and each $r_i$ with $i>n$ goes to
$t_{i-1}\ge t_n$. Thus the comparisons give the desired homotopy by
[pointwise specialisation](../../../theorems/pointwise-specialisation-homotopy.md).
$\blacksquare$
