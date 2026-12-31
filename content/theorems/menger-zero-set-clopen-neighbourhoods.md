---
name: Menger zero sets have clopen neighbourhood bases in zero-dimensional spaces
kind: general
concerns: {properties: [zero-dimensional, menger, strongly-zero-dimensional]}
status: lean
lean: TopologyByExample.Independence.clopen_menger_zero
---
## Statement

Let $A$ be a [zero set](../glossary/zero-and-cozero-sets.md) in a [zero-dimensional](../properties/zero-dimensional.md)
space $X$. If the subspace $A$ is [Menger](../properties/menger.md), every open
set $U$ containing $A$ contains a clopen neighbourhood of $A$.

## Proof

Write $A=f^{-1}(0)$ for a continuous real function $f$. At stage $n$
cover $A$ by the traces of all clopen subsets of
$U\cap\{x:|f(x)|<1/(n+1)\}$. By the Menger property we can make finite
selections covering $A$ in total. Let $V_n$ be the union of the clopen
sets giving the selected traces at stage $n$ and put $V=\bigcup_n V_n$.

The open set $V$ satisfies $A\subseteq V\subseteq U$. Every point
outside $V$ has $|f(x)|>0$, so has a neighbourhood missing all but
finitely many of the $V_n$. Removing the remaining finitely many clopen
sets gives a neighbourhood disjoint from $V$. Thus $V$ is closed. $\blacksquare$
