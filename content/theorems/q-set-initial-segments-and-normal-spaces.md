---
name: Counting branches in a countably compact normal space
kind: general
concerns:
  properties: [countably-compact, normal]
  spaces: [cantor-set]
status: lean
lean: TopologyByExample.ExtremalTree.power_le_of_qSubsets
---
## Statement

Let $X$ be [countably compact](../properties/countably-compact.md)
and [normal](../properties/normal.md). Suppose there is a sequence in
$X$ such that the sets of terms on any two disjoint sets of indices
have disjoint closures.

Let $I$ be well ordered and $(a_i)_{i\in I}$ a family of distinct points
of [Cantor space](../spaces/cantor-set/index.md) such that each
$\{a_j:j\le i\}$ is a [$Q$-set](../axioms/uncountable-q-set.md). Then
$$
|X|\ge 2^{|I|}.
$$

## Proof

*Labels.* Index the sequence by the countably infinite set $D$ of triples
$(n,w,c)$, where $w$ is a word in $2^n$ and $c:2^n\to\{0,1\}$ is a
colouring. Write $x_d$ for the term with label $d$. For each sequence
of labels $z$ fix a cluster point $p(z)$ of $(x_{z(n)})_n$.

For a test $b:D\to\{0,1\}$ put
$$
C(b,v)=\overline{\{x_d:b(d)=v\}}.
$$
The two closed sets $C(b,0)$ and $C(b,1)$ are disjoint by hypothesis.
If $b(z(n))=v$ eventually, then $p(z)\in C(b,v)$.

Already $|X|\ge\mathfrak c$. For each $a\in 2^{\mathbb N}$ use
$z_a(n)=(n,a|n,0)$, with the constant zero colouring. Testing the
$k$th bit of the word, with default $0$ on short words, recovers $a(k)$
from $p(z_a)$. Thus distinct $a$ give distinct points.

*Nodes.* For $i\in I$ and $g:I\to\{0,1\}$ choose
[colourings of finite words](q-sets-and-finite-prefixes.md)
$r^{i,g}_n$ such that for each $j\le i$,
$$
r^{i,g}_n(a_j|n)=g(j)
$$
eventually in $n$. For a branch $f:I\to\{0,1\}$ write $f_{<j}$
for $f$ with all bits from $j$ onwards replaced by zeros. Set
$$
z_{f,j}(n)=(n,a_j|n,r^{j,f_{<j}}_n),\qquad p_{f,j}=p(z_{f,j}).
$$
The point $p_{f,j}$ depends only on the bits strictly before $j$.

*Two tests.* Fix $i$. The test $b_{f,i}(n,w,c)=r^{i,f}_n(w)$ reads
the word. The test $d_i(n,w,c)=c(a_i|n)$ reads the colouring.
The defining property of the colourings gives
$$
\begin{aligned}
j\le i &\implies p_{f,j}\in C(b_{f,i},f(j)),\\
j>i &\implies p_{f,j}\in C(d_i,f(i)).
\end{aligned}
$$

*Counting.* For $v=0,1$ let $F_v$ be the closure of
$\{p_{f,j}:f(j)=v\}$. For every $i$ the two tests give
$$
F_v\subseteq C(b_{f,i},v)\cup C(d_i,f(i)).
$$
If $y\in F_0\cap F_1$, disjointness of the two sides of the first test
forces $y\in C(d_i,f(i))$ for every $i$. Thus $y$ determines $f$.

If $F_0$ and $F_1$ are disjoint, take disjoint open neighbourhoods
$U_0,U_1$ by normality. Put $S=\{d:x_d\in U_1\}$. Then
$$
p_{f,j}\in\overline{\{x_d:d\in S\}}\quad\Longleftrightarrow\quad f(j)=1.
$$
Indeed, a point in $U_1$ in the closure of the sequence is in the
closure of its terms in $U_1$, whereas $U_0$ misses those terms.
The set $S$ determines the branch. At the first difference of two
branches the point $p_{f,j}$ is the same, so one $S$ cannot work for both.

This accounts for every branch by a point of $X$ or a subset of $D$.
Hence $2^{|I|}\le |X|+\mathfrak c=|X|$. $\blacksquare$
