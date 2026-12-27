---
name: 'The real trace'
status: lean
lean: TopologyByExample.preimage_mandelbrotSet_ofReal
order: 3
---
## Statement

$M\cap\mathbb R=[-2,1/4]$.

## Proof

*Inside the interval.* For $-2\le c\le0$ the interval $[c,-c]$ contains $0$ and maps
into itself, since $c^2+c\le-c$. For $0\le c\le1/4$ apply the
[disc bound](quarter-disc.md).

*Outside the interval.* If $c<-2$, the [escape test](escape-test.md) fails at the first
iterate. For $c>1/4$, every real $x$ satisfies
$f_c(x)-x=(x-1/2)^2+c-1/4\ge c-1/4>0$. The orbit grows at least linearly. $\blacksquare$
