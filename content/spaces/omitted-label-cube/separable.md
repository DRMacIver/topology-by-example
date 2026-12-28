---
value: true
status: lean
lean: TopologyByExample.OmissionCube.separable
---
A product of at most continuum many copies of a nonempty finite
discrete space is separable. Indeed, index the coordinates by
distinct binary strings. For each $m$ take all assignments depending
only on the first $m$ bits of the indexing string. There are finitely
many such assignments for each $m$, and together they realise every
finite prescription.

In particular the level at $\infty$ is separable. On a finite level
$n$, let $T$ be the finite set of labels and map $P\times T^B$ onto
$R_n$. Given an array and a choice $t_b$ of label for each block,
replace the entries with label $t_b$ in block $b$ by the default.
Each output coordinate depends continuously on the corresponding
input entry and the chosen label. Every admissible array is obtained
by choosing an omitted label in each block. Thus each finite level is
a continuous image of a separable space, and $X$ is a countable
union of separable subspaces. $\blacksquare$
