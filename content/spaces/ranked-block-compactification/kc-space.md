---
value: true
status: lean
lean: TopologyByExample.RelabelledBlocks.kc
lean_proof: "TopologyByExample.RelabelledBlocks.kc TopologyByExample.RankedBlocks.labels"
---
A subset $S$ of $X$ is closed precisely when it contains the label
of each block it meets infinitely. For a block $A$, every subset of
$A$ becomes closed on adjoining $\ell(A)$, since all other blocks
meet $A$ finitely. Thus the only possible accumulation point of a
subset of $A$ is $\ell(A)$. Indeed, to obtain a neighbourhood of any
other point $y$ missing $A\setminus\{y\}$, take the complement of
$(A\setminus\{y\})\cup\{\ell(A)\}$. A compact set in $X$ meeting
$A$ infinitely must contain such an accumulation point, so it
contains $\ell(A)$. Hence compact subsets of $X$ are closed.

A compact set missing $\infty$ is therefore closed in the
compactification. For a compact set $K$ containing $\infty$, let
$A$ be any block meeting $K$ infinitely. The set
$A\cup\{\ell(A)\}$ is compact by convergence to the label, hence
closed in the compactification by the preceding case. Its intersection
with $K$ is compact in $X$, so contains $\ell(A)$. Thus $K\cap X$
is closed in $X$, as required. $\blacksquare$
