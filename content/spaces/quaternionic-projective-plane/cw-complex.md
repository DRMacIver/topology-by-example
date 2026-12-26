---
value: true
status: lean
lean: TopologyByExample.QuaternionPlane.cw
---
Take the [line at infinity](results/line.md) as a four-sphere
with a single vertex and an open four-cell. Choose a real linear
isomorphism $T:\mathbb R^8\to\mathbb H^2$. With the maximum norm
on $\mathbb R^8$, use the following characteristic map on the
closed unit disk.
$$
\varphi(z)=\bigl[\sqrt{1-\|z\|^2}:Tz\bigr].
$$
The entries never vanish simultaneously, so $\varphi$ is continuous.
The boundary maps into the line at infinity. In the interior the
affine coordinate is
$T(z/\sqrt{1-\|z\|^2})$. The radial map inside $T$ has inverse
$w\mapsto w/\sqrt{1+\|w\|^2}$. Thus the interior maps bijectively
onto the complement of the line. This restriction is a homeomorphism
since the map on the closed disk is closed by compactness and the
[Hausdorff property](t2.md). The attachment has the quotient topology
for the same reason. $\blacksquare$
