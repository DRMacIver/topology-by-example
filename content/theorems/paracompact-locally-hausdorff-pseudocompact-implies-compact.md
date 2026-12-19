---
name: Paracompact locally Hausdorff pseudocompact spaces are compact
kind: implication
hypotheses: [paracompact, locally-hausdorff, pseudocompact]
conclusion: compact
status: lean
lean: TopologyByExample.LocallyHausdorffSpace.compact_of_pseudocompact
---
## Statement

Every [paracompact](../properties/paracompact.md)
[locally Hausdorff](../properties/locally-hausdorff.md)
[pseudocompact](../properties/pseudocompact.md) space is
[compact](../properties/compact.md).

## Proof

First let $U$ be a nonempty open set. The
[shrinking argument](locally-hausdorff-paracompact-sigma-relatively-compact-second-category-implies-not-nowhere-locally-compact.md)
for paracompact locally Hausdorff spaces gives a point $x\in U$ admitting
arbitrarily small closed neighbourhoods. Choose an open neighbourhood $V$
of $x$ with $F=\overline V$ contained in $U$ and in a Hausdorff open
neighbourhood of $x$. As a closed paracompact Hausdorff subspace, $F$ is
normal. On $F$ take a continuous function into $[0,1]$ equal to $1$ at
$x$ and zero on $F\setminus V$. Paste it with zero on $X\setminus V$.
The result is continuous since both pieces are closed.

Now refine any open cover by a locally finite open cover. If it has
infinitely many nonempty members, choose distinct such sets $U_n$ and
construct the above functions $f_n$ inside them. The sum $\sum_n n f_n$
is continuous by local finiteness and takes a value at least $n$ at
each corresponding peak. This contradicts pseudocompactness. The finitely
many nonempty members therefore give a finite subcover of the original
cover. $\blacksquare$
