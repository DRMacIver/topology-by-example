---
name: Compact connected subsets of finite support extensions
kind: general
concerns:
  operators: [finite-support-extension]
  properties: [totally-separated, compact, connected]
status: lean
lean: TopologyByExample.FiniteSupportExtension.finite_of_compact_preconnected
---
## Statement

If $X$ is [totally separated](../properties/totally-separated.md), every
compact connected subset of its
[finite support extension](../operators/finite-support-extension.md) $F(X)$
is finite.

## Proof

Let $K$ be compact and connected. It
[meets only finitely many vertices](finite-support-extension-compact-subsets.md).
Let $A$ be the union of their supports. If $K$ contains no original point
outside $A$, it is finite.

Otherwise, choose an original point $x\in K\setminus A$.
Suppose $K$ contains a second point $z$. The support of $z$ misses $x$.
By intersecting finitely many clopen sets, obtain a clopen set $U$ in $X$
containing $x$ and missing both $A$ and the support of $z$.

In $F(X)$ the set $U$ of original points is open. So is the set of
all points whose support lies in $X\setminus U$. These disjoint open
sets cover $K$, with $x$ in the first and $z$ in the second. This
contradicts connectedness. $\blacksquare$
