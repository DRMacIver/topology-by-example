---
name: 'Compact connected subsets of the ordered pair extension'
kind: general
concerns:
  properties: [punctiform, zero-dimensional, t1]
status: lean
lean: TopologyByExample.OrderedCantorPairs.Extension.punctiform
---
## Statement

The [ordered pair extension](ordered-pair-extension.md) of a
[zero-dimensional](../properties/zero-dimensional.md)
[$T_1$](../properties/t1.md) space is
[punctiform](../properties/punctiform.md). The base may have isolated
points here.

## Proof

Every subset of the added points is closed, since its complement
contains all old points. The extension is $T_1$ since a single old
point can also be omitted from the punctured neighbourhoods.
A compact subset $K$ therefore meets the added closed discrete set
in only finitely many points. Let $F$ be the finite set of their
endpoints.

Suppose $K$ is connected and has at least two points.
If $x\in K\cap X$ lies outside $F$, choose another $y\in K$ and a
clopen neighbourhood $V$ of $x$ in $X$ avoiding $F$ and also $y$
if $y$ is old. The trace $V\cap K$ is open in $K$. Its complement
is open in $K$ as well, since $X\setminus V$ supplies the punctured
neighbourhoods for every added point in $K$. This separates $x$
and $y$ in $K$, a contradiction.

Thus all old points of $K$ belong to $F$. Now $K$ is finite and
$T_1$, hence discrete, again contradicting connectedness. $\blacksquare$
