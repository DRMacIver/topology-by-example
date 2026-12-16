---
name: Separation across consecutive levels
order: 1
status: lean
lean: TopologyByExample.LayeredMoore.countable_labels
---
## Statement

Let $A,B$ be disjoint open subsets of the [layered Moore space](../index.md).
For each $n\in\mathbb Z$, only countably many labels $x$ have
$v(n,x)\in A$ and $v(n+1,x)\in B$.

## Proof

For each such $x$ some $k$ satisfies
$U_k(v(n,x))\subseteq A$ and $U_k(v(n+1,x))\subseteq B$.
Two distinct labels $x,y$ satisfying these inclusions for the
same $k$ cannot agree on their first $k$ bits, since otherwise
$d(n,x,y)\in A\cap B$. Hence at most $2^k$ labels work for
each $k$. $\blacksquare$
