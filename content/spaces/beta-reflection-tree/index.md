---
name: Reflection tree of βℕ
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: TopologyByExample.BetaReflectionTree.nonempty}
lean:
  type: TopologyByExample.BetaReflectionTree
  module: TopologyByExample.Spaces.ReflectionTree
forms:
  subject: the reflection tree of βℕ
---
## Definition

Let $K=\beta\mathbb N$, and let $X$ be the set of finite words in the letters $K$ in which
neighbouring letters are different. Each $x\in K$ acts on $X$: the word $x\cdot w$ is obtained
by removing the first letter of $w$ if this letter is $x$, and by adding $x$ in front of $w$
otherwise. This is an involution. A set $U\subseteq X$ is open if $\{x\in K:x\cdot w\in U\}$
is open in $K$ for every $w\in X$. So the topology is the finest one for which the maps
$K\to X$, $x\mapsto x\cdot w$, are continuous. These maps are injective.

The words form a tree in which $w$ and $x\cdot w$ are adjacent, so the neighbours of each word
form a copy of $K$.

## Description

The space is [homogeneous](homogeneous.md), a [$k_2$-space](k2-space.md) and
[zero-dimensional](zero-dimensional.md), with
[at most $2^{\mathfrak c}$ points](cardinality-at-most-2-to-c.md). Every
[convergent sequence is eventually constant](sequentially-discrete.md), and the space is
[not pseudoradial](pseudoradial.md).

Points are closed: for a fixed $w$, at most one $x$ satisfies $x\cdot w=v$.
