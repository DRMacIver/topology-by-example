---
name: 'A closed null set carrying irrational levels'
order: 11
status: lean
lean: TopologyByExample.LeftDeletion.trace_profile
---
## Statement

Let $c$ be the Cantor staircase on $[0,1]$, extended by $0$ to
the left and $1$ to the right. The *closed trace* is the ordinary
closure
$$
T=\overline{\{x\in\mathbb R:c(x)\text{ is irrational}\}}.
$$
It is compact, Lebesgue null and nowhere dense in the ordinary
line, and $c[T]$ contains every irrational between $0$ and $1$.

## Proof

The set being closed up lies in $[0,1]$. Thus $T$ is compact, and
the intermediate value theorem supplies the required points of $T$.

On $[1/3,2/3]$ the staircase is constant with value $1/2$. To the
left it satisfies $c(x)=c(3x)/2$, and to the right
$c(x)=(1+c(3x-2))/2$. A point with irrational value therefore lies
in $T/3$ or $(T+2)/3$. These compact sets have closed union, so
they cover $T$. Its finite measure is at most two thirds of itself,
hence zero. A closed null set has empty interior and is nowhere
dense. $\blacksquare$
