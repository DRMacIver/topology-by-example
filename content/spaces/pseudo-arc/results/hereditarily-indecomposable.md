---
name: Hereditary indecomposability
status: lean
lean: TopologyByExample.PseudoArcConstruction.hereditarily_indecomposable
---
## Statement

Every subcontinuum of $P$ is indecomposable. More strongly, any two
intersecting subcontinua of $P$ are nested.

## Proof

A connected subset covered by a finite open chain and meeting links $i$
and $j$ meets every intermediate link. Otherwise the unions of the links
before and after a missed link would separate it: nonadjacent links are
disjoint. This statement also includes the endpoint links.

Suppose intersecting subcontinua $A,B\subseteq P$ are not nested. Choose
$x\in A\setminus B$ and $y\in B\setminus A$. Compactness makes their
distances from the opposite subcontinua positive. Choose a stage whose
metric crookedness bound is smaller than both distances, and choose links
$i,j$ containing $x,y$. Exchange the roles of $x$ and $y$ and of $A$ and
$B$ if needed to have $i\le j$.

The return links $k\le l$ are respectively close to the link containing
$y$ and the link containing $x$. Choose $z\in A\cap B$ in some link $r$.
If $k\le r$, the crossing observation makes $A$ meet link $k$, contradicting
its positive distance from $y$. If $r<k$, then $r\le l\le j$, so $B$ meets
link $l$, contradicting its positive distance from $x$. Thus the subcontinua
are nested.

If a subcontinuum is the union of two intersecting subcontinua, nesting
makes one equal to the union. If the two are disjoint, connectedness and
their closedness force one to be empty. This proves hereditary
indecomposability. $\blacksquare$
