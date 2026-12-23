---
name: A small dense subspace of the Cantor cube of weight $2^{\mathfrak c}$
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.SmallDenseCube.Space
  module: TopologyByExample.Spaces.SmallDenseCube
forms:
  subject: the small dense subspace of the Cantor cube
---
## Definition

Let $C$ be the set of all functions $s\colon\mathbb R\times\mathbb N\to\{0,1\}$. For $s\in C$ and $p\in\mathbb R\times\mathbb N$ let $s^{p}$ be the function that differs from $s$ exactly at $p$. For a finite set $F\subseteq\mathbb R$ and $n\in\mathbb N$ we call a function $f\colon C\to\{0,1\}$ *twisted over* $(F,n)$ if

* $f(s)=f(t)$ whenever $s$ and $t$ agree on $F\times\{0,\ldots,n\}$, and
* $f(s^{(x,n)})\ne f(s)$ for all $s\in C$ and $x\in F$.

The space $D$ is the set of all functions that are twisted over some pair $(F,n)$, as a subspace of the product $\{0,1\}^{C}$. The two constant functions belong to $D$, since they are twisted over $(\varnothing,0)$.

The set $C$ has $2^{\mathfrak c}$ elements. So $\{0,1\}^{C}$ is homeomorphic to the [Cantor cube of weight $2^{\mathfrak c}$](../cantor-cube-two-to-c/index.md).

## Description

[Every finite pattern of values is realised by a point of $D$](results/finite-patterns.md), so $D$ is dense in the cube. It has [exactly $\mathfrak c$ points](cardinality-c.md), and [each point has character $2^{\mathfrak c}$](results/character.md). So [the weight exceeds $\mathfrak c$](weight-at-most-c.md). It satisfies the [countable chain condition](countable-chain-condition.md), and [the closure of an open set is controlled by countably many coordinates](results/closures-of-open-sets.md).

The space is [Hausdorff](t2.md), [zero-dimensional](zero-dimensional.md) and [metacompact](metacompact.md), but [not countably paracompact](countably-paracompact.md). It has [countable tightness](countable-tightness.md). Its [compact subsets are finite](anticompact.md), and it is [not of second category](second-category.md). It is [not extremally disconnected](extremally-disconnected.md).
