---
name: 'Zero-dimensional subspaces are nowhere dense'
order: 35
status: lean
lean: TopologyByExample.ThinDeletion.zero_nowhere
when: [crowded, first-countable, hausdorff, baire]
---
## Statement

Let $X$ be crowded, first countable, Hausdorff and Baire.
If $S\subseteq X_\kappa$ is
[zero-dimensional](../../../properties/zero-dimensional.md),
then $S$ is nowhere dense in $X$.

## Proof

Otherwise there is a nonempty original open set $W$ contained
in the original closure of $S$. On $S\cap W$, each relatively
clopen subset $A$ of $S$ is relatively open for the original
topology. Indeed, for $p\in A\cap W$ take a refined neighbourhood
$U\setminus N$ at $p$ with trace on $S$ contained in $A$.
If some $q\in S\cap W\cap U$ were outside $A$, take another
such neighbourhood $V\setminus E$ at $q$ with trace in
$S\setminus A$. The nonempty original open set $W\cap U\cap V$
contains a nonempty open set missing $N\cup E$. This must
meet $S$, a contradiction.

Fix $p\in S\cap W$ and a decreasing original neighbourhood
base $(U_n)$ at $p$. Each $W\cap U_n$ contains a point
$x_n$ of $S$ other than $p$ by density and crowdedness.
The [set of chosen points](choices.md) is an allowed deletion.
Its complement contains a relatively clopen neighbourhood of
$p$ in $S$. By the first paragraph this neighbourhood contains
all sufficiently late $x_n$, a contradiction. $\blacksquare$
