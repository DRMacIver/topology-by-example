---
name: Clopen neighbourhoods away from a collapsed closed set
kind: general
concerns:
  properties: [zero-dimensional]
status: lean
lean: TopologyByExample.Conj3ScatteredNormalZD.clopen_off_collapseOne
---
## Statement

Let $A$ be closed in a
[zero-dimensional](../properties/zero-dimensional.md) space $X$.
On $Y=(X\setminus A)\sqcup\{p\}$ take the final topology of the map
$q:X\to Y$ sending $A$ to $p$ and fixing the remaining points. Thus a
set is open exactly when its inverse image is open. For any
$y\in X\setminus A$ and any open neighbourhood $U$ of $y$ in $Y$
there is a clopen neighbourhood of $y$ in $Y$ contained in $U$.

## Proof

Choose a clopen neighbourhood $C$ of $y$ in $X$ contained in
$q^{-1}(U)\setminus A$. Then $q^{-1}(q(C))=C$, so $q(C)$ is both
open and closed in $Y$. It contains $y$ and lies inside $U$.
$\blacksquare$
