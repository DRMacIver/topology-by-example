---
name: Coded cylinder space
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.CodedCylinderSpace.Point
  module: TopologyByExample.Spaces.CodedCylinderSpace
forms:
  subject: the coded cylinder space
---
## Definition

The points are the finite binary words $X=2^{<\mathbb N}$, including the empty
word $e$. Write $P=2^{\mathbb N}$ for the Cantor space of infinite paths.
Each word $s$ will have a rational height $h(s)$ and a nonempty closed
*support* $S_s$ inside the cylinder $[s]$ of paths beginning with $s$.
The basic open sets are
$$
B(U,a,F)=\{s:S_s\subseteq U,\ h(s)<a\}\setminus F
$$
for $U\subseteq P$ clopen, $a\in\mathbb Q$ and $F\subseteq X$ finite.
These sets cover $X$. To intersect two of them, intersect the clopen sets,
take the smaller height bound and combine the finite exclusions.

**Coding subsets.** Fix an injection $j:X\to\mathbb N$ with $j(s)\ge |s|$,
where $|s|$ is the length of $s$. For instance, enumerate words by increasing
length. A path $p$ codes the subset
$$
K_p=\{s:p(j(s))=1\}.
$$
Every subset has a code. Every cylinder $[s]$ contains a path omitting
$s$ from its coded set, since its first $|s|$ bits leave bit $j(s)$ free.

**Heights and supports.** Choose labels $(q_n,r_n,N_n)$ for the natural
numbers so that each triple in $\mathbb Q\times\mathbb Q\times\mathbb N$
occurs at arbitrarily large indices. Set $h(s)=q_{|s|}$.
Write $p|k$ for the initial word of length $k$. Say that an interval
$(a,b)$ is *full for $p$ from $N$* if
$$
k\ge N,\quad a<q_k<b \quad\Longrightarrow\quad p|k\in K_p.
$$
Set $S_e=P$. For a word $s$ of length $n>0$, its support $S_s$ consists
of the paths $p\in[s]$ satisfying at least one of the following conditions.

- $s\notin K_p$.
- $q_n<r_n$ and $(q_n,r_n)$ is full for $p$ from $N_n$.

The first condition ensures that $S_s$ is nonempty. For fixed $k$,
whether $p|k\in K_p$ depends on finitely many bits, since there are only
finitely many possible words $p|k$. Fullness is an intersection of such
clopen conditions. Thus every support is closed.

## Description

The space is [countable](countable.md), [second countable](second-countable.md),
[T₁](t1.md) and [core-compact](core-compact.md). Yet
[the empty word has no compact neighbourhood](weakly-locally-compact.md).
On the other hand, [some points do have compact neighbourhoods](nowhere-locally-compact.md).

The key to [core-compactness](core-compact.md) is that every path belongs
to supports of arbitrarily long words with heights in any prescribed open
interval. To [rule out compact neighbourhoods](weakly-locally-compact.md),
take the path coding a proposed neighbourhood. Among words of that
neighbourhood supported at this path there can be no greatest height.

The space is [connected](connected.md) but [not hyperconnected](hyperconnected.md)
and [not coherent](results/noncompact-intersection.md). It has [no isolated point](results/deep-words.md).
Thus it cannot be Baire, since it would then be
[of second category](../../theorems/baire-nonempty-implies-second-category.md)
and so [have an isolated point](../../theorems/countable-t1-second-category-implies-isolated-point.md).
