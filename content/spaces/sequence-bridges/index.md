---
name: Branching bridges over convergent sequences
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.SequenceBridges.Space
  module: TopologyByExample.Spaces.SequenceBridges
forms:
  subject: the space of branching bridges over convergent sequences
---
## Definition

Let $S$ consist of all convergent sequences of real numbers, including
constant sequences. Write $s_n$ for the $n$th term of $s\in S$ and
$s_\infty$ for its limit. Take three disjoint sets of points.

* For each $x\in\mathbb R$ take a shared point $d_x$.
* Give each $s\in S$ its own column of points $p_{s,n}$ for $n\in\mathbb N$.
  These remain distinct even for repeated terms.
* For each $s\in S$ and $j\in\mathbb N\cup\{\infty\}$ take vertices
  $v_{s,j,w}$ indexed by finite words $w$ of real numbers, including
  the empty word $\varepsilon$.

Isolate all $d_x$ and $p_{s,n}$. For a word $w$ put
$$
A(s,j,w)=\{d_{s_j}\}\cup
\{v_{s,j,u}:u\text{ is a suffix of }w\}.
$$
The suffixes include $w$ itself and $\varepsilon$. At $v_{s,n,w}$
for $n\in\mathbb N$ take the least open neighbourhood
$$
A(s,n,w)\cup\{p_{s,n}\}.
$$
At $v_{s,\infty,w}$ take the neighbourhood base
$$
A(s,\infty,w)\cup T(s,k),\qquad
T(s,k)=\{p_{s,n}:n\ge k\},\qquad k\in\mathbb N.
$$
These sets and the isolated singletons form a base. At a fixed point
the indicated neighbourhoods are nested. If a vertex lies in a basic
set about another vertex, its word is a suffix of the other word.
Taking a further suffix stays within the original set, and at the
limit index one can retain the same tail.

## Description

The finite-index vertices link each term to the shared point of the
same real value. The vertices at infinity make the label map a
[quotient onto the real line](results/real-quotient.md). The space is
[connected](connected.md), so its
[only clopen sets are the empty set and the whole space](../../theorems/connected-implies-countable-clopens.md).
Yet it is [not pseudocompact](pseudocompact.md). This rules out the
projectively Rothberger property, which
[implies strong zero-dimensionality](../../theorems/projectively-rothberger-implies-strongly-zero-dimensional.md).
A connected strongly zero-dimensional space is
[strongly connected](../../theorems/connected-strongly-zero-dimensional-implies-strongly-connected.md)
and hence [pseudocompact](../../theorems/strongly-connected-implies-pseudocompact.md).

The space is [$T_0$](t0.md), [first countable](first-countable.md)
and [σ-discrete](sigma-discrete.md). It has a
[compact open basis](compact-open-basis.md),
[dense isolated points](dense-isolated-points.md) and a
[σ-locally finite $k$-network](sigma-locally-finite-k-network.md).
The branching forces every nonempty closed set to be
[uncountable](results/closed-sets.md), giving
[pseudonormality](pseudonormal.md).
