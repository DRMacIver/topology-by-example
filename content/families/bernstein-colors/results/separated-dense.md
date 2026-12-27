---
name: 'A dense set avoiding prescribed differences'
order: 22
status: lean
lean: TopologyByExample.BernsteinGroup.separated_dense
---
## Statement

For every countable $D\subseteq V$ there is a countable $E\subseteq X$
dense in $V$ such that for all distinct $u,v\in E$,
$$
u-v\notin\{q(x-y)\mid q\in\mathbb Q,\ x,y\in D\}.
$$

## Proof

List the nonempty members of a countable base of $X$, with repetitions
if necessary. Choose a point of each in turn. For each previous choice
$v$ exclude its translates $v+q(x-y)$ with $q\in\mathbb Q$ and $x,y\in D$.
There are only countably many exclusions and the open set has
[size continuum](open-size.md). The forbidden differences are closed
under negation, so either ordering of two chosen points works.
The resulting set is dense in $X$, which is [dense in $V$](density.md). $\blacksquare$
