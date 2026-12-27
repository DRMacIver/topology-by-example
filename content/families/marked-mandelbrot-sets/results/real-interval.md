---
name: 'The part of the real trace to the right of minus two'
status: lean
lean: TopologyByExample.preimage_markedMandelbrotSet_inter_Ici
order: 11
---
## Statement

For real $x$ put $m=\max(1/2,|x|)$. Then
$$
 M_x\cap[-2,\infty)=[-2,m-m^2],
$$
where an interval with upper endpoint below $-2$ is empty.

## Proof

For $c>1/4$ the gain on each real iterate is at least $c-1/4$,
so all real orbits escape. For $-2\le c\le1/4$ put
$\beta=(1+\sqrt{1-4c})/2$. The interval $[-\beta,\beta]$ maps into
itself. Indeed $\beta^2+c=\beta$, $1/2\le\beta\le2$ and
$c=\beta-\beta^2\ge-\beta$. For any $y>\beta$,
$f_c(y)-y=(y-\beta)(y+\beta-1)\ge(y-\beta)^2$.
A point below $-\beta$ maps above $\beta$. Thus precisely the
points of this interval stay bounded. Since $t-t^2$ decreases
on $[1/2,\infty)$, $|x|\le\beta$ means $c\le m-m^2$. $\blacksquare$
