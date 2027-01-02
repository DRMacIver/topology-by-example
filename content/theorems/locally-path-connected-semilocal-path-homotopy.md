---
name: Semilocal simple connectivity gives local homotopy of parallel paths in locally path connected spaces
kind: implication
hypotheses: [locally-path-connected, semilocally-simply-connected]
conclusion: local-path-homotopy
status: lean
lean: TopologyByExample.LiftedGroups.path
---
## Statement

A [locally path connected](../properties/locally-path-connected.md)
and [semilocally simply connected](../properties/semilocally-simply-connected.md)
space has [local homotopy of parallel paths](../properties/local-path-homotopy.md).

## Proof

Fix $x\in X$ and choose an open path connected neighbourhood $U$ inside
a neighbourhood whose loops based at $x$ contract in $X$. Given paths
$p,q$ from $a$ to $b$ in $U$, choose a path $r$ from $x$ to $a$ in $U$.
The loop $r p q^{-1} r^{-1}$ contracts in $X$ with $x$ fixed.
Cancelling the initial and final paths gives $[p]=[q]$ in the fundamental
groupoid of $X$. $\blacksquare$
