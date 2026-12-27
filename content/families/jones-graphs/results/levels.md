---
name: 'Bernstein sections at every height'
order: 6
status: lean
lean: TopologyByExample.JonesGraph.Example.level_bernstein
---
## Statement

For each $y\in\mathbb R$ the horizontal section
$L_y=\{x\in\mathbb R\mid f(x)=y\}$ is a
[Bernstein subset of the line](../../bernstein-colors/index.md).

## Proof

Given any uncountable closed $F\subseteq\mathbb R$, the graph meets
both $F\times\{y\}$ and $F\times\{y+1\}$. The first point gives
a member of $F\cap L_y$, the second a member of $F\setminus L_y$. $\blacksquare$
