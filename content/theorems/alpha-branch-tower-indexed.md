---
name: 'Indexed $\gamma$-selection on a generalised tower with the finite sets'
kind: general
concerns:
  spaces: [cantor-set]
status: lean
lean: TopologyByExample.Alpha.GeneralizedTower.eventual_selection
---
## Statement

Let $X\subseteq\mathbb N^{\mathbb N}$ be an
[$\aleph_1$-generalised tower](alpha-interval-lower.md).
In [Cantor space](../spaces/cantor-set/index.md) identify subsets
of $\mathbb N$ with their characteristic functions. Let
$L=\mathrm{Fin}\cup\{x[\mathbb N]:x\in X\}$, where
$\mathrm{Fin}$ consists of all finite subsets of $\mathbb N$.

A set $T\subseteq 2^{\mathbb N}$ has *indexed $\gamma$-selection*
if for every array of open sets $U_{n,i}\subseteq 2^{\mathbb N}$
with each $z\in T$ belonging to $U_{n,i}$ for all sufficiently
large $i$ in each fixed row $n$, there is a function
$p:\mathbb N\to\mathbb N$ such that
$$
z\in U_{n,p(n)}\quad\text{for all sufficiently large }n
\quad\text{for each }z\in T.
$$
The array may have repeated entries.

The set $L$ has indexed $\gamma$-selection.

## Proof

The hypothesis on the array for $T=L$ gives eventual membership
in every row both for finite sets and for the ranges of elements
of $X$. In particular each such range has eventual membership
in every sufficiently late row. Thus the
[diagonal selection theorem](alpha-branch-tower-diagonal.md)
applies and gives $p$. $\blacksquare$
