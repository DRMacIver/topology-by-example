---
value: false
status: lean
lean: TopologyByExample.FiniteColour.not_submetacompact
lean_proof: TopologyByExample.FiniteColour.not_submetacompact (w := true)
---
Use the cover by all open sets containing at most one of the $x_i$.
It covers since it includes $D$ and each $N(i,\emptyset)$. Given any
sequence of open refinements, choose for every $n$ and $i$ a member
$V_{n,i}$ of refinement $n$ containing $x_i$. For fixed $n$ these
members are distinct, since each contains only one $x_i$.

Choose finite sets of colourings $F_{n,i}$ with
$N(i,F_{n,i})\subseteq V_{n,i}$. By the theorem on
[finite images on a countably infinite set](../../theorems/finite-images-on-a-countable-set.md),
there is a countably infinite $M$ such that for each $n$ infinitely
many $i\in M$ have every colouring in $F_{n,i}$ finite in image on
$M$. For those $i$ we have $d_M\in V_{n,i}$. Thus $d_M$ has infinite
order in every refinement in the sequence. $\blacksquare$
