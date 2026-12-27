---
name: Approximating final reals at one Miller coordinate
kind: general
status: lean
lean: TopologyByExample.Forcing.ProperIteration.millerIter_predictor
references:
  - source: zdomskyy-2018-menger
    locator: 'arXiv version, Lemma 2.4'
    note: 'Approximation along the successive branches of a Miller tree by finite families of reals.'
---
## Statement

Start with a countable transitive model $M$ of ZFC and iterate Miller
forcing with countable supports for $\omega_2^M$ stages. Write $M_*$
for the final extension and $M_\alpha$ for the extension obtained by
restricting the generic filter to the first $\alpha$ stages.
Fix $\alpha<\omega_2^M$. There is a function
$d\in\mathbb N^{\mathbb N}$ in $M_{\alpha+1}$ with the following
property.

For every $x\subseteq\mathbb N$ in $M_*$ there is a sequence
$(a_n)$ of subsets of $\mathbb N$ in $M_\alpha$ such that for every
$b\in\mathbb N^{\mathbb N}$ in $M_\alpha$ some $n$ satisfies
$$
 b(n)<d(n)\qquad\text{and}\qquad
 x\cap[0,b(n))=a_n\cap[0,b(n)).
$$

## Proof

A Miller tree is a nonempty tree of finite sequences in which every node has a
splitting extension and every splitting node has infinitely many
children. Let $r$ be the generic branch at stage $\alpha$. Enumerate
the pairs $(s,j)$ of a finite sequence and a natural number in
$M_\alpha$. At each index $n$ listing $(s,j)$ set $d(n)=r(|s|)$.
In particular, every node gets infinitely many indices and the choice
of $d$ is independent of $x$.

*Finite approximations.* Fix a name for $x$. The fusion argument gives
in $M_\alpha$ a finite nonempty family $B_s$ of subsets of $\mathbb N$
and a function $m_s\colon\mathbb N\to\mathbb N$ for each $s$. If
$s^\frown i$ is an initial segment of $r$ and $i>m_s(k)$, some
$y\in B_s$ agrees with $x$ on the first $k$ bits.

Here are the details behind this use of fusion. Treat the nodes $s$
one at a time, protecting a finite set of coordinates and a finite
part of their splitting structure at each step. At $s$ work over the
earlier generic filter. If $s$ has at most one child, raise the
threshold beyond its possible child index. Otherwise, above each child
$i$ choose a continuation which reduces the possibilities for the
first $i$ bits of $x$ to a list of bounded length. The bound is
independent of $i$. It is the product of the finite bounds on the
numbers of decisions needed at the protected later coordinates.
At level $n$ protect the first split above each prefix of length at
most $n$ with entries below $n$. At each such split reserve the least
successor at or above each threshold less than $n$. There are at most
$(n+1)^n$ protected splits. For a finite colouring of a maximal antichain
deciding the prefix below the current tree, retain one attainable colour on infinitely many
large children at each protected split, and at most $n$ further colours
for reserved children outside the bounded prefixes. Grafting the
corresponding refinements bounds the number of colours by
$(n+1)^{n+1}$. At the first of several protected coordinates use as
colours the lists obtained for the remaining ones and take their union.

Pad the lists to the same finite length, extending the binary strings
by zeros. Pass to an infinite subsequence on which each position in
the list converges in Cantor space. Take the limits as $B_s$. Thin
the tree to these children with their chosen continuations, retaining
also the finitely many children required for fusion and leaving the
tree unchanged away from $s$. Fix $L$ above the exceptional indices.
For each $k$ choose $m_s(k)\ge\max(L,k)$ large enough to ensure
agreement of every retained possibility with some limit through the
first $k$ bits.

The choices over the earlier filter must work together as a condition
of the iteration. Properness covers the countably many chosen
continuations by a countable ground-model family. Below the refined
tree, keep the original tail if there is no child $i>L$ at $s$.
Otherwise restrict to the cone of such a child and use its continuation.

The possible binary prefixes below each continuation form a table in
the ground model. Use names for the finite family and its thresholds.
Call a continuation safe below a successor condition if no stronger
condition can force a child $i$ at $s$ while its earlier restriction
forces both $i>m_s(k)$ and disagreement of a possible length-$k$
prefix with every member of $B_s$. For the continuations chosen
above, the cutoff and convergence ensure that the projections of
such bad conditions miss the earlier generic filter. Strengthening
the earlier restriction within that filter therefore excludes all
these conditions.

Strengthen the earlier prefix to force that safe choices are dense
below the refined tree. Indeed, the projections of successor conditions
admitting no such choice miss the earlier generic filter. By genericity
a condition in the filter has no extension in this projection.
Mix the choices along a maximal antichain of
prefixes through stage $\alpha$. Only countably many tails occur, so
their combined support is countable.

At the coordinates before $\alpha$ the same finite decision argument
keeps suitable choices dense below the earlier restriction. In the
fusion sequence eventually protect every active coordinate at every
finite level. Since fusion is available below any starting condition,
we can take a fused condition in the full generic. For each $s$ there
is a dense choice of earlier prefixes at which one can read names for
$B_s$ and $m_s$. Replacing the prefix by one from the restricted generic
keeps the condition in the full generic. The relation on prefixes and
names is in the ground model. Using it with the earlier generic
filter gives the entire sequence of families and thresholds in $M_\alpha$.

*Using the approximations.* In $M_\alpha$, at the indices assigned to $s$, list the
members of $B_s$ as $a_n$, allowing repetitions. Given $b$ in $M_\alpha$,
choose one such index for each member and let $k_s$ exceed the finitely
many values of $b$ there. By genericity the branch passes through
some $s^\frown i$ with $i$ larger than both $k_s$ and $m_s(k_s)$.
Indeed, below any tree one can choose a splitting node $s$ and restrict
to the cone of a sufficiently large child.

Choose $y\in B_s$ agreeing with $x$ on the first $k_s$ bits and take
its chosen index $n$. Then $a_n=y$ and $b(n)<k_s<i=d(n)$, as
required. $\blacksquare$
