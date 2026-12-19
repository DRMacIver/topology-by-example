---
name: Clopen neighbourhoods away from two collapsed closed sets
kind: general
concerns:
  properties: [zero-dimensional]
status: lean
lean: TopologyByExample.Conj3ScatteredNormalZD.clopen_off_collapseTwo
---
## Statement

Let $A,B$ be disjoint closed sets in a
[zero-dimensional](../properties/zero-dimensional.md) space $X$.
Put $Y=(X\setminus(A\cup B))\sqcup\{p_A,p_B\}$ with $p_A\ne p_B$.
Let $q:X\to Y$ send $A$ to $p_A$, $B$ to $p_B$ and fix all other
points. Give $Y$ the topology in which a set is open exactly when
its inverse image is open. For $y\in X\setminus(A\cup B)$, each
open neighbourhood $U$ of $y$ in $Y$ contains a clopen neighbourhood
of $y$ in $Y$.

## Proof

The open set $q^{-1}(U)\setminus(A\cup B)$ contains a clopen
neighbourhood $C$ of $y$ in $X$. Since $C$ is disjoint from
$A\cup B$, the inverse image of $q(C)$ is $C$. Thus $q(C)$ is a clopen
neighbourhood of $y$ in $Y$ contained in $U$. $\blacksquare$
