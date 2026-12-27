---
name: 'Quasiconformal maps preserve bounded turning'
kind: general
concerns: {properties: [locally-connected, connected]}
status: lean
lean: TopologyByExample.IsRingQuasiconformal.isBoundedTurning_image
---
## Statement

If a subset of the plane has [bounded turning](bounded-turning-local.md),
so does its image by any [quasiconformal plane homeomorphism](quasiconformal-relative-distances.md).

## Proof

Let $h$ be the homeomorphism and take the
[relative distance constant](quasiconformal-relative-distances.md) $\delta$
for $h^{-1}$. Repeating the estimate $n$ times for $n\ge1$ shows that
$$
|h(y)-h(x)|\le\delta^n |h(z)-h(x)|\quad\Longrightarrow\quad
|y-x|\le 2^{-n}|z-x|.
$$
Use the intermediate points at fractions $\delta,\ldots,\delta^{n-1}$
of the segment from $h(x)$ to $h(z)$.

For a turning constant $C$ of the original set take $2^n>C$.
Join distinct $x,y$ in a connected subset of diameter at most $C|y-x|$.
For each point $z$ of that subset the displayed conclusion is impossible.
Thus the image of the subset lies in the ball of radius
$\delta^{-n}|h(y)-h(x)|$ about $h(x)$. It is connected, so $2\delta^{-n}$
is a turning constant for the image. Equal points only need a singleton. $\blacksquare$
