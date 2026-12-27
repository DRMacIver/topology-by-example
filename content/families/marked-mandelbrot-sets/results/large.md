---
name: 'A Cantor set at and beyond radius two'
status: lean
lean: TopologyByExample.homeomorph_cantor_markedMandelbrotSet
order: 10
when: [large]
---
## Statement

If $|z|\ge2$ then $M_z$ is homeomorphic to Cantor space.

## Proof

Suppose $c\in M_z\cap M$. Since $c\in M$, we have $|c|\le2$.
Since also $c\in M_z$, the escape test gives $|z^2+c|\le2$. Thus
$$
 4\le |z|^2\le |z^2+c|+|c|\le 4
$$
and $|c|=2$. But $|c^2+c|\le2$ implies $|c+1|\le1$. The only point
on $|c|=2$ satisfying this bound is $-2$.

So the intersection has at most one point. Every nontrivial connected
subset of $M_z$ would have to lie in it by the [exterior argument](exterior.md).
Now use the [Cantor criterion](cantor.md). $\blacksquare$
