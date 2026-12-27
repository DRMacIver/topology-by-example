---
name: 'Compatibility of countable matrices over an initial rectangle'
kind: general
status: lean
lean: TopologyByExample.TaggedRows.Matrix.Condition.pair
---
## Statement

Take $\mu=\mathfrak c$, $\kappa=\mu^+$, $\lambda=\kappa^+$
and [unbounded sets](tagged-row-templates.md) $S_d\subseteq\kappa$
with pairwise bounded intersections for $d<\lambda$.
Choose one distinguished label below $\lambda$.

A condition $p$ consists of

* a countable set $D_p\subseteq\lambda$ containing the
  distinguished label and a countable $C_p\subseteq\kappa$,
* a binary matrix on $D_p\times C_p$, with entry one at
  $(d,i)$ allowed only if $i\in S_d$,
* a countable partial function $\omega_1\to\mathbb R$.

Write $q\le p$ if $q$ extends all these data and for every
$d\in D_q$ there are $e\in D_p$ and $a<\kappa$ such that
on $C_p$ the row of $d$ in $q$ is the row of $e$ in $p$
cut below $a$. Cutting sets entries at and above $a$ to zero.
Cuts compose by taking their minimum.

In every family of more than $\mu$ conditions two distinct
indices have a common strengthening.

## Proof

*Representatives.* Write the family as $(p_j)_{j\in J}$.
Build a set $M$ of size at most $\mu$ in the disjoint union
of $J$, the labels and the columns. Include all predecessors
of each column in $M$. For each countable set of labels $R$
and countable set of columns $C$ in $M$, consider those $p_j$
for which $C$ is an initial segment of $C_{p_j}$. Record

1. the partial function,
2. the positions of the ones in $R\times C$,
3. the set of row patterns on $C$.

There are at most $\mu$ records, since $\mu^{\aleph_0}=\mu$.
For every realised record put one representative index into
$M$, together with its row labels and columns. These closure
requirements are possible by iteration for $\omega_1$ stages.
At each stage the number of countable requests is at most
$\mu$, and each column has at most $\mu$ predecessors.
Every countable request in the union occurs at some stage.

*Gluing.* Take $j\notin M$. For $p=p_j$ let $R,C$ be its
labels and columns in $M$. Its remaining columns come after
$C$. The corresponding representative $q$ in $M$ has all
its labels and columns there. On any common cell the two
conditions agree by the second item.

Take their union, putting zeros at unassigned positions of
the combined rectangle. An added row from $p$ agrees on $C$
with an old row of $q$ by the third item, and on the remaining
columns of $q$ it vanishes. This is a cut at the first such
remaining column, or above all columns of $q$ if there are
none. Old rows of $q$ are unchanged on its columns. Exchanging
the roles of $p$ and $q$ gives the same for $p$, so this
matrix with the common partial function strengthens both. $\blacksquare$
