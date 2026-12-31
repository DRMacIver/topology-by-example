---
name: 'A countable family of sets controlling compact-finite sets when infinity has a weak base'
kind: general
concerns:
  properties: [weakly-first-countable, compact]
  operators: [one-point-compactification]
status: lean
lean: TopologyByExample.OnePointTests.compact_finite_stages
---
## Statement

Suppose the [one-point compactification](../operators/one-point-compactification.md)
$X^*$ is [weakly first countable](../properties/weakly-first-countable.md).
Call a subset of $X$ *compact-finite* if it meets every
[compact](../properties/compact.md) subset in only finitely many points.
There are sets $D_n\subseteq X$ for $n\in\mathbb N$ such that

* every set with compact closure lies in some $D_n$, and
* every compact-finite set meets each $D_n$ in only finitely many points.

## Proof

By the [weak base test at infinity](one-point-weak-base-test.md)
there are sets $E_n$ such that a closed subset of $X$ is compact
precisely when it lies in some $E_n$. Put
$$D_n=\{x\in X:\overline{\{x\}}\subseteq E_n\}.$$
If $\overline A$ is compact it lies in some $E_n$, so $A\subseteq D_n$.

Fix a compact-finite set $B$ and a natural number $n$. Write
$S=B\cap D_n$ and put $F=\bigcup_{x\in S}\overline{\{x\}}$.
For any compact $K$ the saturation $K^\uparrow$, the intersection
of all open sets containing $K$, is compact. Indeed every finite
family of open sets covering $K$ covers its saturation.
If $\overline{\{x\}}$ meets $K$ then $x\in K^\uparrow$.
Thus $F\cap K$ is the trace on $K$ of the union of the finitely
many singleton closures indexed by $S\cap K^\uparrow$.

It follows that $F$ is sequentially closed, since a convergent
sequence together with its limit is compact. The space $X$ is weakly
first countable by the same weak base test, hence
[sequential](weakly-first-countable-implies-sequential.md).
Thus $F$ is closed. Since $F\subseteq E_n$, it is compact.
Now $S\subseteq F\cap B$ is finite as required. $\blacksquare$
