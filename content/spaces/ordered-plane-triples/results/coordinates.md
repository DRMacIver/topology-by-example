---
name: 'Shape and affine coordinates'
status: lean
lean: TopologyByExample.PlaneTriples.coordinates
order: 10
---
## Statement

There is a homeomorphism
$F_3(\mathbb C)\cong(P\times S^1)\times(\mathbb R\times\mathbb C)$,
where $P=\mathbb C\setminus\{0,-1\}$.

## Proof

Put $v=b-a$. Record
$$
\left(\left(\frac{d-b}{v},\frac{v}{|v|}\right),(\log |v|,a)\right).
$$
The ratio omits $0$ and $-1$ precisely because $d$ differs from both
$b$ and $a$. From $((p,u),(t,a))$ recover $v=e^tu$, then $b=a+v$
and $d=b+pv$. Both recipes are continuous. $\blacksquare$
