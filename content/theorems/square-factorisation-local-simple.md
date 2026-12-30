---
name: Local simple connectivity from factorisations of the square
kind: general
concerns: {properties: [locally-path-connected, semilocally-simply-connected, locally-simply-connected, t2, totally-disconnected]}
status: lean
lean: TopologyByExample.MonotoneLight.SquareTest.localSimple
---
## Statement

Let $X$ be [locally path connected](../properties/locally-path-connected.md)
and [semilocally simply connected](../properties/semilocally-simply-connected.md).
Suppose every continuous map $I^2\to X$ factors as a composite
$$
I^2\xrightarrow{g}Y\xrightarrow{q}X
$$
of continuous maps, where $Y$ is Hausdorff and contains no simple
closed curve, and the fibres of $q$ are totally disconnected.
Then $X$ is [locally simply connected](../properties/locally-simply-connected.md).

## Proof

Given $x\in X$, choose an arbitrarily small open path connected
neighbourhood $V$ of $x$ such that every loop in $V$ based at $x$
contracts in $X$. Every loop in $V$ based at any $y\in V$ contracts
in $X$ as well, by conjugating with a path from $x$ to $y$ in $V$.

For such a loop $p$, factor a based contraction of $p$ as $q\circ g$.
The three sides of the square mapping to $y$ under the contraction
have connected image under $g$ in a single fibre of $q$, so $g$ is
constant there. On the remaining side $g$ gives a loop $P$ with
$q\circ P=p$. The image of $P$ is path connected, Hausdorff and
contains no simple closed curve, so it is
[weakly contractible](no-circle-weak-contraction.md). In particular
$P$ contracts as a based loop in its image. Composing with $q$ gives
a contraction of $p$ in $V$. Thus $V$ is simply connected. $\blacksquare$
