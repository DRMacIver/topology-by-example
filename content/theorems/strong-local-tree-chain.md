---
name: Point closures in strongly locally homogeneous spaces are chains
kind: general
concerns: {properties: [strongly-locally-homogeneous]}
status: lean
lean: TopologyByExample.StrongLocalTree.chain
---
## Statement

Let $X$ be [strongly locally homogeneous](../properties/strongly-locally-homogeneous.md).
Write $x\le y$ if $x\in\overline{\{y\}}$. For any $z\in X$, the points of
$\overline{\{z\}}$ form a chain in this preorder. In other words, if
$x\le z$ and $y\le z$, then $x\le y$ or $y\le x$.

## Proof

Suppose $x\le z$ and $y\le z$ but $x\not\le y$. Choose a basic open
neighbourhood $U$ of $x$ missing $y$ on which homeomorphisms fixing
$X\setminus U$ pointwise act transitively. As $x\le z$, we have $z\in U$.
A homeomorphism taking $z$ to $x$ while fixing $y$ carries $y\le z$
to $y\le x$. $\blacksquare$
