---
name: 'A retraction onto a round circle'
status: lean
lean: TopologyByExample.MandelbrotBoundary.exists_periodTwo_retraction
order: 14
---
## Statement

There is a continuous map $r:B\to S^1$ with $r(-1+u/4)=u$ for every $u\in S^1$.

## Proof

The [period-two disc](../../mandelbrot-interior/results/period-two.md) is a component
of the interior of $M$, so its circumference lies in $B$. Its centre $-1$ is off
$B$. The map $r(c)=(c+1)/|c+1|$ has the required values. $\blacksquare$
