---
name: Countably many points distinguish sections on a Lindelöf product
kind: general
concerns: {properties: [lindelof, functionally-countable]}
status: lean
lean: TopologyByExample.FunctionallyCountable.distinguish_sections
---
## Statement

Let $X\times Y$ be [Lindelöf](../properties/lindelof.md) and
$f\colon X\times Y\to\mathbb R$ continuous. There is a countable set
$D\subseteq Y$ such that any two sections $f(x,\cdot)$ and $f(x',\cdot)$
agreeing on $D$ agree everywhere.

## Proof

For each $n\ge1$ take a countable cover of the product by open rectangles
on each of which any two values of $f$ differ by less than $1/n$.
Continuity supplies a cover by such rectangles and Lindelöfness
gives a countable subcover. For each pair of rectangles in this subcover
whose $Y$-sides meet, choose a point of the intersection. Include pairs
of identical rectangles. Let $D$ collect these points for all $n$.

Suppose the two sections agree on $D$. For $y\in Y$ and $n\ge1$ take
rectangles at stage $n$ containing $(x,y)$ and $(x',y)$. Both $Y$-sides
contain $y$, so there is a chosen point $d$ common to them.
Now $f(x,d)=f(x',d)$ and hence $|f(x,y)-f(x',y)|<2/n$.
Letting $n$ tend to infinity proves equality. $\blacksquare$
