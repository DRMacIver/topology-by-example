---
name: 'Homology in positive degrees'
status: lean
lean: TopologyByExample.MandelbrotInterior.subsingleton_positiveHomology
order: 8
---
## Statement

For every commutative ring $R$ and every $n>0$, $H_n(U;R)=0$.

## Proof

In the [product description](planes.md), contract the plane factor linearly to the
origin. This is a deformation retraction onto a discrete space. Its positive degree
homology vanishes since each singular simplex lies in a single point component. $\blacksquare$
