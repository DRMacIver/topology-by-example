---
name: Tagged level space
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.TaggedLevels.Space
  module: TopologyByExample.Spaces.TransversalLevels
forms:
  subject: the tagged level space
---
## Definition

The underlying set is $\mathbb N$. Use distinct positive integers to code
the triples $(r,s,k)$ with $r\in\{1,2\}$, $s$ a finite binary word and
$k\in\mathbb N$. Leave infinitely many integers unused. The first
coordinate is the *tag* and the length of $s$ is the *level*.

Fix an [unbounded family admitting eventually different selections](../../theorems/unbounded-family-different-selections.md)
$S$ of strictly increasing functions $\mathbb N\to\mathbb N$ of size
$\mathfrak b$, the [bounding number](../../theorems/bounding-dominating-splitting-numbers.md).
Thus no single function eventually dominates all members of $S$.
For any infinite $M_n\subseteq\mathbb N$, one can choose $m(n)\in M_n$
so that each $f\in S$ agrees with $m$ only finitely often.

Take all characteristic functions of the ranges $f[\mathbb N]$ with
$f\in S$ and adjoin all eventually zero binary sequences. The resulting
set $T$ has cardinality $\mathfrak b$, since a strictly increasing
function is determined by its range and the added set is countable.
Fix a bijection $e:S\to T$ and let $w_f(n)$ be the first $n$ bits of
$e(f)$. Use the combined trace
$$
C_f=\{(1,w_f(n),f(n))\mid n\in\mathbb N\}
\cup\{(2,w_f(n),k)\mid n\in\mathbb N,\ 0\le k\le f(n)\}.
$$

Every positive integer is isolated. A set $U$ containing $0$ is open
exactly when $A\setminus U$ is finite for every $A\subseteq\mathbb N$
meeting each $C_f$ in a finite set. This rule is preserved by enlarging
$U$ and by finite intersections, so it defines a topology.

## Description

This [countably infinite](countably-infinite.md)
[Hausdorff](t2.md) space has [just one nonisolated point](almost-discrete.md).
It satisfies [$\alpha_3$ and the partial transversal dichotomy](alpha-3.md).
The first tag supplies levels on which the
[full transversal dichotomy fails](full-transversal-dichotomy.md).
Columns on the second tag witness [failure of $\alpha_2$](alpha-2.md).

Sending $0$ to $\infty$ and retaining the positive integers
[embeds this space](results/embedding.md) into the
[tagged level compactum](../tagged-level-compactum/index.md).
The [countable space](results/character.md) and the
[compactum](../tagged-level-compactum/results/character.md) both have
character and weight $\mathfrak b$.
