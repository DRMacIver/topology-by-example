---
name: Scott sums with marked branches
parameters: 'a subset $A$ of Cantor space $C=2^{\mathbb N}$'
conditions:
  - id: admissible
    statement: '$A$ admits simultaneous local constancy'
    lean: '(TopologyByExample.MarkedScottSum.IsMarking A)'
  - id: nonempty
    statement: '$A$ is nonempty'
    lean: '(A.Nonempty)'
  - id: countable
    statement: '$A$ is countable'
    lean: '(A.Countable)'
    implies: [admissible]
    implies_proof: 'TopologyByExample.MarkedScottSum.marking_countable h_countable'
  - id: finite
    statement: '$A$ is finite'
    lean: '(A.Finite)'
    implies: [countable]
    implies_proof: 'h_finite.countable'
  - id: empty
    statement: '$A$ is empty'
    lean: 'A = ∅'
    implies: [finite]
    implies_proof: 'by rw [h_empty]; exact Set.finite_empty'
  - id: dense
    statement: '$A$ is dense in $C$'
    lean: '(Dense A)'
    implies: [nonempty]
    implies_proof: 'h_dense.nonempty'
  - id: uncountable
    statement: '$A$ is uncountable'
    lean: '¬ A.Countable'
    implies: [nonempty]
    implies_proof: 'TopologyByExample.MarkedScottSum.nonempty_of_uncountable h_uncountable'
  - id: full
    statement: '$A=C$'
    lean: 'A = Set.univ'
    implies: [uncountable, dense]
    implies_proof: 'by rw [h_full]; first | exact dense_univ | exact TopologyByExample.MarkedScottSum.uncountable_branches'
lean:
  binders: '(A : Set (ℕ → Bool))'
  space: TopologyByExample.MarkedScottSum.Space A
  module: TopologyByExample.Spaces.MarkedScottSums
references:
  - source: xu-yang-2020-upper-vietoris
    locator: 'Theorem 4.1 and Corollary 5.14'
    note: 'Second countability and the Scott topology of the Smyth power space of a metrizable subspace of Cantor space.'
  - source: xu-zhao-2020-well-filtered-sober-problems
    locator: '§2, Theorem 6.7'
    note: 'The Smyth power space and the Scott topology of its specialisation order.'
  - source: caruvana-clontz-holshouser-2024-selection
    locator: '§§2–3'
    note: 'Open covers of finite and compact sets.'
forms:
  subject: a Scott sum with marked branches
---
## Definition

Let $C=2^{\mathbb N}$ with the product topology. Write $[a]_k$ for the set
of branches agreeing with $a\in C$ on the first $k$ bits. A set $A\subseteq C$
specifies which branches are *marked*.

Use the coding of sequences from the [Scott tower of Cantor codes](../../spaces/scott-tower/index.md).
In detail, read a branch $x$ as a matrix whose entry at $(i,j)$ is bit
$j^2+i$ if $i<j$ and bit $i^2+i+j$ otherwise. Number both bits and rows
from zero. Write $c(x)$ for the first row and $h_i(x)$ for row $i+1$.
The $i$th term $t_i(x)$ agrees with $c(x)$ on the first $i$ bits. For
$j\ge i$ put
$$
t_i(x)(j)=
\begin{cases}
h_i(x)(j+1)& h_i(x)(0)=1,\\
c(x)(j)& h_i(x)(0)=0.
\end{cases}
$$
Any sequence $y_i\in[c]_i$ with prescribed centre $c$ has such a code.
Put $c$ in the first row and prefix each $y_i$ by a $1$ in row $i+1$.

Define the *supports* recursively by
$$
L_0(x)=\{x\},\qquad
L_{n+1}(x)=L_n(c(x))\cup\bigcup_{i\in\mathbb N}L_n(t_i(x)).
$$
A support $S$ is *allowed* if for every $a\in A$ some $k$ satisfies
$S\cap[a]_k\subseteq\{a\}$. Let $P_A$ consist of the allowed supports
from all finite depths, identifying equal sets. Give $P_A$ the
[Scott topology](../../glossary/scott-topology.md) for reverse inclusion.

Give $A$ its subspace topology from $C$. Its [Smyth powerdomain](../../operators/smyth-powerdomain.md)
$Q_A$ consists of its nonempty compact subsets, with basic open sets
$\square V=\{D\in Q_A:D\subseteq V\}$ for $V$ open in $A$.
The **Scott sum with marked branches** is $X_A=P_A\sqcup Q_A$ with
the [disjoint sum topology](../../operators/sum.md).

Say that $A$ *admits simultaneous local constancy* if for every nonempty
compact space $H$ and every sequence of continuous maps $v_i:H\to C$,
there is a point $p\in H$ such that each $v_i$ with $v_i(p)\in A$
is constant on some neighbourhood of $p$.

## Description

Every $X_A$ is [sequential](values/sequential.md) and
[has the Scott topology](values/scott.md). At each mark $a$ there is
a copy of $\{a\}$ in each summand. Every compact set has
[an open neighbourhood](results/finite-diagonal.md) containing both
copies at only finitely many marks. For uncountable $A$ this prevents
[$\omega$-Lindelöfness](values/not-omega-lindelof.md) and
[$k$-Lindelöfness](values/not-k-lindelof.md), even for
[choices of $A$](../../spaces/lindelof-marked-scott-sum/index.md)
making $X_A$ [Lindelöf](values/lindelof.md).

Countably many marks give a [countable network](values/countable-network.md).
Finitely many yield a [$\sigma$-compact space](values/sigma-compact.md).
For [dense marks](values/not-sigma-compact.md) no countable compact cover
exists. Marking [every branch](values/not-lindelof.md) destroys
Lindelöfness.
