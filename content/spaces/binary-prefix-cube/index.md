---
name: Boolean cube with prefix restrictions
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.PrefixCube.Space
  module: TopologyByExample.Spaces.PrefixCube
forms:
  subject: the Boolean cube with prefix restrictions
---
## Definition

Let $B=\{0,1\}^{\mathbb N}$ be the set of infinite binary strings and
$P=\{0,1\}^{B\times B}$ the product of discrete two-point spaces.
View $x\in P$ as an array, with block $b$ consisting of the entries
$x(b,a)$ for $a\in B$.

At level $n\in\mathbb N$, prescribe $b(n)$ as the default value in
block $b$. The set of exceptions in that block is
$$
E_n(x,b)=\{a\in B:x(b,a)\ne b(n)\}.
$$
Let $R_n$ consist of the arrays $x$ such that, in every block $b$,
distinct strings in $E_n(x,b)$ have distinct initial segments of
length $n$. Thus each block has at most $2^n$ exceptions.

With $\mathbb N\cup\{\infty\}$ the one-point compactification of
the discrete space $\mathbb N$, give
$$
X=(\{\infty\}\times P)\cup
\bigcup_{n\in\mathbb N}(\{n\}\times R_n)
$$
the subspace topology of $(\mathbb N\cup\{\infty\})\times P$.

## Description

This [compact](compact.md) [Hausdorff](t2.md) space is
[sequentially pseudocompact](sequentially-pseudocompact.md) but
[not selectively sequentially pseudocompact](selectively-sequentially-pseudocompact.md).
Open sets can be shrunk to cylinders mentioning only finitely
many blocks. A countable sequence of cylinders therefore leaves
most blocks unrestricted. By contrast, a choice of an array on
each successive level specifies the values in every block, and
some block forces oscillation on any given subsequence.
