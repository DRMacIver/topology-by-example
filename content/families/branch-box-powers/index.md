---
name: Uniform powers with branch tests
aliases: [Uniform box powers of a countable alphabet]
parameters: 'a set $A\subseteq\mathbb N^{\mathbb N}$ of branches'
conditions:
  - {id: nonempty, statement: '$A$ is nonempty', lean: 'A.Nonempty'}
  - {id: infinite, statement: '$A$ is infinite', lean: 'A.Infinite'}
  - {id: countable, statement: '$A$ is countable', lean: 'A.Countable'}
  - {id: uncountable, statement: '$A$ is uncountable', lean: '¬ A.Countable'}
  - {id: closed, statement: '$A$ is closed in Baire space', lean: '(IsClosed A)'}
  - {id: cantor, statement: '$A$ contains a copy of Cantor space', lean: '(TopologyByExample.BranchBox.Rich A)'}
  - {id: constants, statement: '$A$ consists of all constant branches', lean: 'A = TopologyByExample.BranchBox.constants'}
  - {id: binary, statement: '$A$ consists of all binary branches', lean: 'A = TopologyByExample.BranchBox.binary'}
  - {id: all, statement: '$A$ is the whole of Baire space', lean: 'A = Set.univ'}
lean:
  binders: '(A : Set TopologyByExample.BranchBox.Branch)'
  space: 'TopologyByExample.BranchBox.Space A'
  module: TopologyByExample.Spaces.BranchBoxProfiles
references:
  - source: qagt-v32n2-p79-nyikos
    locator: 'Definition 1.3, pp. 81–82, Problems 3 and 5, p. 83, and Example 2.4, pp. 84–85'
    note: 'The questions concern normality of uniform box powers. Example 2.4 uses a different uniformity to study tightness.'
---
## Definition

Write $B=\mathbb N^{\mathbb N}$ for [Baire space](../../spaces/baire-space/index.md).
A **word** is a sequence of natural numbers with finite support.
At level $n$ a branch $a\in B$ has word
$$
c_n(a)(i)=
\begin{cases}
a(i)+1 & i<n\text{ and }a(i)<n,\\
0 & \text{otherwise}.
\end{cases}
$$
Thus $c_n(a)$ records the part of the graph of $a$ in the first
$n$ rows and columns. A zero means that the entry is blank.

The alphabet $D$ consists of the triples $(n,w,d)$ of a level
$n\in\mathbb N$, a word $w$ and a datum $d\in\mathbb N$. The **test**
for $a\in A$ succeeds on this letter if $w=c_n(a)$.

For $N\in\mathbb N$ and finite $F\subseteq A$ let $E(N,F)$ relate
two letters if

* their levels are equal,
* the letters are identical when their common level is below $N$, and
* they give the same answer to each test in $F$.

These equivalence relations form a base for a uniformity on $D$.
Define $X_A$ to be the **uniform box power** of this alphabet.
Its points are sequences of letters. A basic neighbourhood of $x$
consists of the $y$ with $x(j)\mathrel{E(N,F)}y(j)$ for every $j$,
using one bound and one finite set of tests throughout.

## Description

The alphabet is countably infinite. Each letter is isolated by
taking the bound above its level. In the
[proximal game](results/proximal.md) the first player can force
eventual constancy with no branch tests at all.

On the power, the number of tests controls
[three local cardinal functions](results/characters.md).
Countably many tests give a
[completely metrizable](values/completely-metrizable.md) space.
A Cantor set of tests makes the power
[nonnormal](values/normal.md), even though it remains
[strongly Choquet](values/strongly-choquet.md). Such a set of tests
also prevents the [amalgamation of convergent sequences](values/alpha-4.md)
required by $\alpha_4$.
Thus a [closed set of tests](results/closed-tests.md) gives a
normal power precisely when it is countable.
