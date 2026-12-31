---
name: Sequentially open fibres of the circle matrix construction
kind: general
concerns:
  properties: [alpha-1, alpha-1-5, alpha-2, alpha-3, alpha-4]
status: lean
lean: TopologyByExample.Alpha.Torus.Matrix.copies
---
## Statement

Let $S\subseteq K$, with $K$ and $r_i=(u_i,v_i)$ as in the
[paired row construction](circle-matrix-connected-rows.md). For a
finitely supported integer vector $w$ write $r(w)=\sum_i w(i)r_i$.
Put
$$
E(S)=\{(x,0)+r(w):x\in S,\ w\in\mathbb Z^{(I)}\}.
$$
Then $E(S)$ is covered by
[sequentially open copies](alpha-sequentially-open-copies.md) of $S$.

## Proof

For fixed $w$, translation sends $S\times\{0\}$ homeomorphically
onto a copy $C_w$ of $S$ in $E(S)$. This copy is closed there. Indeed,
if $r(w)$ and $r(w')$ agree in the second factor, the
[null coefficient test](circle-matrix-null-coefficients.md) applied
to the constant sequence $w-w'$ gives $w=w'$. Thus $C_w$ is precisely
a fibre of the second projection, whose target is Hausdorff.

If a sequence from $C_{w_n}$ converges to a point of $C_w$, the
second components of $r(w_n-w)$ tend to zero. The same test gives $w_n=w$ eventually, proving sequential openness.
$\blacksquare$

The copies $C_w$ are thus the nonempty fibres of the second projection,
and they are closed in $E(S)$.
