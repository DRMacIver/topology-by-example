---
name: Closed order graphs between levels
order: 2
status: lean
lean: TopologyByExample.ScottTower.isClosed_le
---
## Statement

For any $m,n$ the set of $(x,y)\in C^2$ such that $(m,x)\le(n,y)$
is closed for the ordinary Cantor topologies.

## Proof

The cut relation has closed graph. Each individual cut is continuous
and successive cuts tend uniformly to the fully cut code, since
every prescribed finite set of bits stabilises after a fixed number
of cuts independent of the starting code. Thus if $x_j\to x$ and
$y_j\to y$ with $y_j$ a cut of $x_j$, either a single cut index
occurs infinitely often, or one can pass to cut indices tending to
infinity. In both cases $y$ is a cut of $x$, including the possibility
of a fully cut code.

Likewise the relation sending a code to its centre and terms has
closed graph. The terms are continuous functions of the code and
converge uniformly to its centre by the initial bit agreement.

A cut can only remove terms or replace them by the centre. Thus
going from level $m$ to level $n\le m$ amounts to $m-n$ successive
choices of a centre or term followed by one cut. These finitely
many closed relations compose to a closed relation, since projecting
a closed subset of a finite product of compact Hausdorff spaces
gives a compact, hence closed, set. For $n>m$ the graph is empty.
$\blacksquare$
