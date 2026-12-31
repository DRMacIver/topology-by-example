---
value: true
status: lean
lean: TopologyByExample.Alpha.NoethTower.four
---
Suppose $(S_n)_n$ are countably infinite sets converging to $x$.
For each $n$ choose a block $F_n=F(p_n,A_n)$ meeting $S_n$
infinitely, using [maximality](results/maximal.md) after omitting
$\infty$. The block is closed, so it contains $x$. In particular $x$
is a node.

If some block occurs infinitely often, take the union of the
corresponding traces $S_n\cap F_n$. It converges to $x$ by the
[cofinite topology of the block](noetherian.md).

Otherwise there are infinitely many different block indices.
At each stage distinguish the first and second names given to $x$.
For one of these two choices there are infinitely many distinct
indices where $\ell(A_n)$ differs from the chosen name of $x$ at
$p_n$. Keep those rows and put
$$
 U=\bigcup_{\text{retained }n}(S_n\cap F_n).
$$
By [concentration](results/concentration.md), $U$ is positive at a
stage $q$ where $x$ is permitted. The labelling therefore supplies
a block $F(q,A)$ meeting $U$ infinitely whose label $\ell(A)$ is
the chosen name of $x$ at $q$.

This block contains $x$ and has different index from every retained
block. Hence it meets each retained block in a finite set.
The countably infinite set $F(q,A)\cap U$ converges to $x$ and must
meet infinitely many of the original $S_n$.
$\blacksquare$
