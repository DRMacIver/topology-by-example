---
name: All powers below the number of projections are Lindelöf on every subspace
kind: general
concerns: {properties: [lindelof-square, hereditarily-lindelof]}
status: lean
lean: TopologyByExample.ProjectivePowers.Family.positive
---
## Statement

Let $X_I$ be a [sum of binary projections](diamond-souslin-omitted-word.md)
with $I$ finite. For every $S\subseteq X_I$ and every $m<|I|$, the
power $S^m$ is [Lindelöf](../properties/lindelof.md).

## Proof

Induct on $m$. The zeroth power is a singleton. For the
inductive step let $m>0$, and suppose a family of open sets in $X_I^m$
covers $S^m$.

Fix a list of summands $\sigma:m\to I$. Let $R$ consist of
the $m$-tuples of names $u$ for which one covering member
contains the entire product of cones above the projections
$p_{\sigma(k)}(u_k)$. Choose a level $\alpha$ by
[finite-tuple reflection](diamond-reflection-for-finite-tree-tuples.md).
For each tuple in $R$ with all heights below $\alpha$, choose
one witnessing member of the cover. This makes countably many
choices.

Suppose $x\in S^m$ has these summands and all heights at least
$\alpha$. Choose integer rows representing its coordinates,
and take their restrictions to level $\alpha$, with row numbers
$\pi(k)$. The [rectangle lemma](souslin-omitted-word-rectangles.md)
provides a tuple of extensions in $R$ respecting all
identifications made by $\pi$, since $m<|I|$. This also works
above every earlier tuple of initial segments. Reflection gives
a tuple in $R$ below $\alpha$ consisting of predecessors of the
original rows. Its chosen covering member contains $x$.

Take the union of the selections for the finitely many lists
of summands, and a common upper bound on their levels.
Every remaining tuple has some coordinate below this bound.
There are only countably many possibilities for its position
and value. Each such slice is a copy of $S^{m-1}$, so the
induction hypothesis gives countably many more covering
members on each slice. $\blacksquare$
