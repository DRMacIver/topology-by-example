---
name: Boolean flags over the prefix cube
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.FlaggedCube.Space
  module: TopologyByExample.Spaces.FlaggedSelections
forms:
  subject: the space of Boolean flags over the prefix cube
---
## Definition

Let $Y$ be the [Boolean cube with prefix restrictions](../binary-prefix-cube/index.md).
Write $B=\{0,1\}^{\mathbb N}$, $I=B\times B$ and $L=\mathbb N\cup\{\infty\}$.
A point of $Y$ is a pair $(m,x)$ of a level $m\in L$ and an array
$x\in\{0,1\}^I$ satisfying the prefix restrictions at that level.
Attach a second array $t\in\{0,1\}^I$, whose entries are called flags.

A prescription $(l,e,u,v)$ consists of $l\in L$,
$e:\mathbb N\to I$ and $u,v\in B$. It requires
$$
m=l,\qquad x(e(k))=u(k),\qquad t(e(k))=v(k)
\quad(k\in\mathbb N).
$$
Allow repetitions and even incompatible requirements. Fix a bijection
from $B$ to the set of prescriptions, which has cardinality
$\mathfrak c$ since $\mathfrak c^{\aleph_0}=\mathfrak c$.
Assign to each $i=(b,a)\in I$ the prescription indexed by $b$.
Thus every prescription has uncountably many copies.

Take the subspace $X$ of $Y\times\{0,1\}^I$ consisting of the triples
$(m,x,t)$ satisfying the prescription of every $i$ with $t(i)=1$.
The flag coordinates have the discrete two-point topology.

## Description

The [compact](compact.md) [Hausdorff](t2.md) space $X$ is
[sequentially pseudocompact](sequentially-pseudocompact.md) but
[not selectively sequentially pseudocompact](selectively-sequentially-pseudocompact.md).
A single flag can impose countably many restrictions, making
$X$ an [almost P-space](almost-p-space.md)
[without isolated points](has-isolated-point.md).
