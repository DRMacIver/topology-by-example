---
name: 'Borel subsets of normal subspaces are meagre'
order: 50
status: lean
lean: TopologyByExample.RigidTraces.normal_category
---
## Statement

Every nonmeagre Borel subset of $X$ contains a closed discrete subset of
$X$ of cardinality $\mathfrak c$.

If $Y\subseteq X$ is [normal](../../../properties/normal.md), every
Borel set $B$ of $X$ contained in $Y$ is meagre in $X$. In particular
every normal Borel subspace is
[σ-closed-discrete](../../../properties/sigma-closed-discrete.md).

## Proof

First, every nonmeagre Borel subset $A$ of $X$ contains a closed
discrete subset of cardinality $\mathfrak c$. By the
[Borel calculation](borel-sets.md) its projection is an ordinary
nonmeagre set with the property of Baire. Take a
[nowhere dense compact subset of size $\mathfrak c$](../../../theorems/thin-compact-baire.md)
there. Its inverse image lies inside $A$ and is closed discrete by
the [nowhere density calculation](../../../theorems/nodec-branch-traces.md).

Choose one point of $Y$ from each member of a countable π-base
meeting $Y$, and let $D$ be this countable set. As in the
[π-base argument](../../../theorems/nodec-countable-pi-weight-countable-extent-imply-hereditarily-separable.md),
$Y\setminus\overline D$ is nowhere dense in $X$. If $B$ were
nonmeagre, then $B\cap\overline D$ would also be nonmeagre and Borel.
A closed discrete set of size $\mathfrak c$ in this intersection
lies in $\operatorname{cl}_Y D$, a separable closed subspace of the
normal space $Y$. This contradicts
[Jones' lemma](../../../theorems/jones-lemma-implies-not-normal.md).

If $Y$ itself is Borel, it is therefore meagre, hence
[σ-closed-discrete](meagre-sets.md). $\blacksquare$
