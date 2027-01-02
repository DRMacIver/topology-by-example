---
name: Noetherian tagged level space
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.TaggedLevels.Blocks.Point
  module: TopologyByExample.Spaces.TransversalNoetherian.Profile
forms:
  subject: the Noetherian tagged level space
---
## Definition

Give $\mathbb N$ a topology using the traces of the
[tagged level space](../tagged-level-space/index.md). Keep the same
coding of triples $(r,s,k)$ by distinct positive integers, leaving
infinitely many integers unused. The *tag* $r$ is $1$ or $2$, the
word $s$ is a finite binary word and the *height* $k$ is a natural
number. The *level* of a triple is the length of $s$.

Use the same [family $S$ of strictly increasing functions](../../theorems/unbounded-family-different-selections.md)
$\mathbb N\to\mathbb N$ of size
[$\mathfrak b$](../../theorems/bounding-dominating-splitting-numbers.md).
No single function eventually dominates all of $S$. For any sequence
of infinite sets $M_n\subseteq\mathbb N$ one can choose $m(n)\in M_n$
so that each $f\in S$ agrees with $m$ only finitely often.

Label the functions by distinct infinite binary sequences. Use the same
bijection $e$ as in the tagged level space, from $S$ onto the set consisting
of the characteristic functions of the ranges of members of $S$ and all
eventually zero binary sequences. The ranges determine the increasing
functions, and the additional sequences form a countable set, so this
set of labels has size $\mathfrak b$.

Write $w_f(n)$ for the first $n$ bits of $e(f)$. The *trace* of $f$ is
$$
 C_f=\{(1,w_f(n),f(n))\mid n\in\mathbb N\}
 \cup\{(2,w_f(n),k)\mid n\in\mathbb N,\ 0\le k\le f(n)\}.
$$
Use all singletons and all traces $C_f$ as a closed subbase.
Thus a basic neighbourhood of $x$ is the complement of a finite
union of singletons and traces, each missing $x$.

## Description

This [countably infinite](countably-infinite.md) [$T_1$](t1.md)
space is [Noetherian](noetherian.md), [hyperconnected](hyperconnected.md)
and [strongly Fréchet–Urysohn](strongly-frechet-urysohn.md).
It satisfies [$\alpha_3$ and the partial transversal dichotomy](alpha-3.md).
Both [$\alpha_2$](alpha-2.md) and the
[full transversal dichotomy](full-transversal-dichotomy.md) fail
at every unused integer. These points form a
[dense set](hyperconnected.md). Every set converges to the point
of height zero on the second tag over the empty word, so the space
[fails to be homogeneous](homogeneous.md).

The space has a [countable network](results/character.md). Its
[$k$-network weight, character and weight](results/character.md)
are all $\mathfrak b$. Its
[open extension](../open-extension-noetherian-tagged-levels/index.md)
gives the same separation of the dichotomies with a focal point.
