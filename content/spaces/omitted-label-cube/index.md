---
name: Boolean cube with omitted labels
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.OmissionCube.Space
  module: TopologyByExample.Spaces.OmissionCube
forms:
  subject: the Boolean cube with omitted labels
---
## Definition

Write $B=\{0,1\}^{\mathbb N}$ and $P=\{0,1\}^{B\times B}$,
with the product topology on $P$ and discrete factors. Fix a bijection
$p:\mathbb N\times\mathbb N\to\mathbb N$. At each level
$n\in\mathbb N$ assign each column $a\in B$ the label
$$
L_n(a)=(a(p(n,0)),\ldots,a(p(n,n))).
$$
The labels are binary words of length $n+1$. Labels at distinct levels
use disjoint sets of bits.

Let $R_n$ consist of those arrays $x\in P$ such that for each
$b\in B$ there is a label $t$ with
$$
L_n(a)=t \ \Longrightarrow\ x(b,a)=b(n).
$$
Thus in each block $b$ the columns where the entry differs from
the default $b(n)$ omit at least one label. The omitted label
may depend on the block.

With $\mathbb N\cup\{\infty\}$ the one-point compactification of the
discrete natural numbers, take the subspace
$$
X=(\{\infty\}\times P)\cup
\bigcup_{n\in\mathbb N}(\{n\}\times R_n)
\subseteq (\mathbb N\cup\{\infty\})\times P.
$$

## Description

This [separable](separable.md) [compact](compact.md)
[Hausdorff](t2.md) space is
[sequentially pseudocompact](sequentially-pseudocompact.md) but
[not selectively sequentially pseudocompact](selectively-sequentially-pseudocompact.md).
The number of labels grows, so any finite list of columns eventually
misses a label. On the other hand, a single column can realise any
prescribed sequence of omitted labels, one at each level.
